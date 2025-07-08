From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: fix run0 failing to run commands
Date: Tue, 08 Jul 2025 17:40:40 +0000
Message-ID: <419588.c3049788513@nixpkgs.nixlore.dev>
In-Reply-To: <419588@nixpkgs.nixlore.dev>
References: <419588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419588#issuecomment-3049788513
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco While I don't claim any authority on pam stuff, I've read about it a bit and my opinion is that it is distro and user specific and that the upstream pam stack isn't necessarily authoritative. For example, the upstream pam stack doesn't include say kerberos login, or smartcards/yubikey. I see the upstream stack as the bare minimum required.

Also note that while run0 is a multi-call for the systemd-run binary, systemd-run itself uses the same PAM stack as say `systemctl` when used without sudo. So in effect run0 is not simply an alias, and behaves differently than systemd-run itself.

I am not familiar with the details, but one option is to have run0 present, but show a message similar to the message shown by `timedatectl set-timezone foo/bar`.

Another option is to enable the systemd-run0 pam service by default, as atleast on my system it is identical to the pam service for sudo, ie files `/etc/pam.d/{sudo,systemd-run0}` are the same when I have the fix in this PR in my config.

@SuperSandro2000 Could you comment on the possibility of using the "priority" feature to have a stub run0 that shows an error message as the primary run0 binary, and setting `security.run0.enable` would swap the priority to the actual run0? Or perhaps (ab)using symlinks to symlink run0 to a stub rather than systemd-run when unconfigured?

A user could still get around this by manually making a symlink, but that would just produce the current error message as the pam service would be missing.

I guess the bigger question is should run0 be "working" out of the box with no config, or should it be gated behind an enable option.
