From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: conditional enabling of services
Date: Tue, 13 May 2025 12:04:54 +0000
Message-ID: <399051.c2876237091@nixpkgs.nixlore.dev>
In-Reply-To: <399051@nixpkgs.nixlore.dev>
References: <399051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399051#issuecomment-2876237091
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to confirm my understanding of how this change will affect my setup.

I'm on 24.11 and I don't currently have `services.xscreensaver.enable` set to `true`, but I do have the `xscreensaver` binary available in my environment.  I run it when I want the screensaver to be active.  When I'm done with it, I normally run `killall xscreensaver`.

With the change in this PR, I'll now have to make sure to set `security.pam.services.xscreensaver.enable = true`, otherwise something bad happens.  The release notes don't really make it clear what bad thing will happen if I don't set this option, but maybe I'm not able to actually unlock the screensaver?

Is this understanding correct?

_edit_: It turns out that if you don't have `security.pam.services.xscreensaver.enable = true`, then you _are_ able to run `xscreensaver`, and it still locks your screen.  However, it doesn't allow you to log back in.  It instead gives you a message that password authentication is not allowed.
