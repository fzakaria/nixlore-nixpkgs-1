From: "MartiniMoe" <MartiniMoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Sat, 08 Jun 2024 16:27:58 +0000
Message-ID: <278704.c2156094796@nixpkgs.nixlore.dev>
In-Reply-To: <278704@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#issuecomment-2156094796
X-GitHub-Login: MartiniMoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm currently trying to implement my Nextcloud backups with a similar script, but somewhat different, because I directly want to backup the data directory with borg backup.

The problem I'm facing is, that my nextcloud cannot be set to maintenance mode, even when I run the script as the nextcloud user:

```
Jun 08 16:25:11 myhost borgbackup-job-nextcloud_data-start[112532]: Cannot write into "config" directory!
Jun 08 16:25:11 myhost borgbackup-job-nextcloud_data-start[112532]: This can usually be fixed by giving the web server write access to the config directory.
Jun 08 16:25:11 myhost borgbackup-job-nextcloud_data-start[112532]: But, if you prefer to keep config.php file read only, set the option "config_is_read_only" to true in it.
Jun 08 16:25:11 myhost borgbackup-job-nextcloud_data-start[112532]: See https://docs.nextcloud.com/server/29/go.php?to=admin-config
```

Has anyone of you faced this issue? Or do you have any ideas what else might be needed so successfully set maintenance mode from my script? Thanks :)
