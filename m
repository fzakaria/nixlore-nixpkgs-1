From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: run0 doesn't set envvars from PAM (like doas)
Date: Wed, 16 Oct 2024 15:47:51 +0000
Message-ID: <347697.c2417230111@nixpkgs.nixlore.dev>
In-Reply-To: <347697@nixpkgs.nixlore.dev>
References: <347697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347697#issuecomment-2417230111
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, a solution turns out to be to include `LOCALE_ARCHIVE` in the `run0` env:
```console
❯ run0 --setenv=LOCALE_ARCHIVE printenv
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to manage system services or other units.
Authenticating as: acid
Password:
==== AUTHENTICATION COMPLETE ====
LANG=ru_RU.UTF-8
PATH=/nix/store/1lbc6v5p1a3rn4rjaqnz0694xfbq8dxq-systemd-256.4/bin/
USER=root
LOGNAME=root
HOME=/root
SHELL=/bin/sh
INVOCATION_ID=2539aed89f5742aa875730ea78bd70e6
TERM=st-256color
SYSTEMD_EXEC_PID=840737
MEMORY_PRESSURE_WATCH=/sys/fs/cgroup/user.slice/run-u365.service/memory.pressure
MEMORY_PRESSURE_WRITE=c29tZSAyMDAwMDAgMjAwMDAwMAA=
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
SUDO_USER=acid
SUDO_UID=1000
SUDO_GID=100

❯ run0 --setenv=LOCALE_ARCHIVE ls
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to manage system services or other units.
Authenticating as: acid
Password:
==== AUTHENTICATION COMPLETE ====
 ardour      iso             olbackup    org    src    www     Видео       Загрузки      Музыка         'Рабочий стол'
 Documents   kernel-report   olbackup2   prog   Sync   бекуп   Документы   Изображения   Общедоступные   Шаблоны
```
And, of course, `locale` command not doesn't misbehave like [there](https://github.com/systemd/systemd/issues/34682#issuecomment-2402672191)
```console
❯ run0 --setenv=LOCALE_ARCHIVE locale
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to manage system services or other units.
Authenticating as: acid
Password:
==== AUTHENTICATION COMPLETE ====
LANG=ru_RU.UTF-8
LC_CTYPE="ru_RU.UTF-8"
LC_NUMERIC="ru_RU.UTF-8"
LC_TIME="ru_RU.UTF-8"
LC_COLLATE="ru_RU.UTF-8"
LC_MONETARY="ru_RU.UTF-8"
LC_MESSAGES="ru_RU.UTF-8"
LC_PAPER="ru_RU.UTF-8"
LC_NAME="ru_RU.UTF-8"
LC_ADDRESS="ru_RU.UTF-8"
LC_TELEPHONE="ru_RU.UTF-8"
LC_MEASUREMENT="ru_RU.UTF-8"
LC_IDENTIFICATION="ru_RU.UTF-8"
LC_ALL=
```

Judging by the PATH value, this `printenv` output is the only env that PID1 is aware about. Would it be a good idea to add `LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive` to that env?
