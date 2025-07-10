From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea-actions-runner: registers hundreds of runners because of permission denied
Date: Thu, 10 Jul 2025 03:51:30 +0000
Message-ID: <422967.c3055284102@nixpkgs.nixlore.dev>
In-Reply-To: <422967@nixpkgs.nixlore.dev>
References: <422967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422967#issuecomment-3055284102
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce this and there were no recent changes to the module. We decided to use `DynamicUser=true` since the beginning.

Did you mess with `systemd.services.gitea-runner-default.serviceConfig` before in any way or tried to create the `gitea-runner` user yourself? You shouldn't.

The easiest way to get your StateDirectory into a sane state would be the following commands (essentially a fancy and safer `rm`):

```bash
# systemctl stop gitea-runner-default.service
# systemctl clean --what=state gitea-runner-default.service
# systemctl start gitea-runner-default.service
```

Note that this does delete your whole `/var/lib/gitea-runner` (or rather `/var/lib/private/gitea-runner`) directory, meaning all your configured runners will be reset. If you forget to stop all your runners before running `systemctl clean`, the command will bail and exit before deleting the directory.
