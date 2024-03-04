From: "Bujiraso" <Bujiraso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Desktop: Display bounds broken & mouse-click completely unusable, userland entirely broken on 23.11
Date: Mon, 04 Mar 2024 15:24:31 +0000
Message-ID: <273549.c1976835744@nixpkgs.nixlore.dev>
In-Reply-To: <273549@nixpkgs.nixlore.dev>
References: <273549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273549#issuecomment-1976835744
X-GitHub-Login: Bujiraso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's definitely demons that occur when keeping my monitor plugged in too early. That's a whole tire fire I won't get into here, but yeah, changing drivers to intel, nvidia, or nouveau (all valid options for me) fixes nothing.

What's terribly interesting is that I brought this newest configuration backwards and it seems to still be broken.
Then I run a `# nix-channel --update` and `# nixos-rebuild switch` and that does more than any configuration ever seems to.

Is it simply the case that the kernel is busted for months? I've read on the net that there's been regressions with laptop and multi-GPU setups.

Anyway, for anyone else struggling, signs are pointing to  *much* deeper issues, particularly what the kernel is doing wrong. The closer and closer I get to fixes, the more I'm troubleshooting dri, drm, fb, CRTC's, etc -- that's all kernel-side stuff.
