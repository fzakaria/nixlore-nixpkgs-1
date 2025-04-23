From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-run0: PAM failure after successful auth
Date: Wed, 23 Apr 2025 07:14:04 +0000
Message-ID: <361592.c2823290277@nixpkgs.nixlore.dev>
In-Reply-To: <361592@nixpkgs.nixlore.dev>
References: <361592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361592#issuecomment-2823290277
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping this; for me this problem has surfaced recently.

```
[1] 09:13:07 dominik@schwarzbaer:/home/dominik
(C) + run0 -u admin
==== AUTHENTICATING FOR org.freedesktop.systemd1.manage-units ====
Authentication is required to start transient unit 'run-p24907-i25207.service'.
Authenticating as: Dominik Schrempf (dominik)
Password:
==== AUTHENTICATION COMPLETE ====
[1] 09:13:17 dominik@schwarzbaer:/home/dominik
(C) + echo $?
217
```

Relevant `journalctl` output:
```
Apr 23 09:13:17 schwarzbaer polkitd[2487]: Operator of unix-process:24907:153432 successfully authenticated as unix-user:dominik to gain TEMPORARY authorization for action org.freedesktop.systemd1.manage-units for system-bus-name::1.92 [run0 -u admin] (owned by unix-user:dominik)
Apr 23 09:13:17 schwarzbaer systemd[1]: Starting [run0] /run/current-system/sw/bin/bash...
Apr 23 09:13:17 schwarzbaer (bash)[24923]: run-p24907-i25207.service: Failed to determine user credentials: No such process
Apr 23 09:13:17 schwarzbaer (bash)[24923]: run-p24907-i25207.service: Failed at step USER spawning /run/current-system/sw/bin/bash: No such process
Apr 23 09:13:17 schwarzbaer systemd[1]: run-p24907-i25207.service: Main process exited, code=exited, status=217/USER
Apr 23 09:13:17 schwarzbaer systemd[1]: run-p24907-i25207.service: Failed with result 'exit-code'.
Apr 23 09:13:17 schwarzbaer systemd[1]: Failed to start [run0] /run/current-system/sw/bin/bash.
Apr 23 09:13:17 schwarzbaer polkitd[2487]: Unregistered Authentication Agent for unix-process:24907:153432 (system bus name :1.91, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8) (disconnected from bus)
```

EDIT: I think this affects screen unlock with `i3lock`.
