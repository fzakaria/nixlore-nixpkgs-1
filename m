From: "cottand" <cottand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_(BROKEN_DOWNGRADE)_Update_request:_nomad_1.7.7_=E2=86=92_1.?= =?utf-8?q?8_(was_1.8)?=
Date: Sun, 09 Jun 2024 08:33:32 +0000
Message-ID: <318450.c2156391447@nixpkgs.nixlore.dev>
In-Reply-To: <318450@nixpkgs.nixlore.dev>
References: <318450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318450#issuecomment-2156391447
X-GitHub-Login: cottand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @koalalorenzo ! 

First off, apologies for the incident. That update in nixpkgs should have never happened to begin with, and we reverted `nomad` back to `nomad_1_7` preceisely so more people _did not_ find themselves in the same situation as you. It was our responsibility as maintainers prevent the kind of scenario you faced, and we didn't pass that test.

Secondly, we are well aware that Nomad in general should not be downgraded. The problem we had was that `nomad_1_7` became Nomad 1.8, and even less desirable state of affairs, which affected `nomad` too. Again, sorry.

>  I would prefer in the future to see nomad pkgs always have the latest, and if I wanted to stick to 1.7 I would use nomad_1_7.

We will not update `nomad` to `nomad_1_8` yet - we usually wait for 1.8 to break past 1.8.0, or more often wait for 1.9. But we do always try to keep up to date with the latest version of Nomad in nixpkgs, so we do have `nomad_1_8`.

This 'do not pin the absolute latest' is also the policy for several other packages, for example `go` vs `go_1_22`.

You can 'get ahead' of `nomad` by using `nomad_1_8` directly. I suggest you do this in order to fix the bad state of your config. You can replace your `nomad` usages manually, or use an overlay to do `nomad = nomad_1_8;` .

Because you have another way of using Nomad 1.8, and it is undesirable for us to push `nomad` to 1.8, we will be closing this issue when https://github.com/NixOS/nixpkgs/pull/318474 is merged.

> I have to be honest: I appreciate your work a log! I am happy to use Nix and even contribute with a small monthly donation. Thank you for your help!

Glad to hear that otherwise it's working out for you, and thanks for your donation! Your frustration was understandable, and I hope this issue helped clarify it a bit.


---

Hey @eclairevoyant , I started https://github.com/NixOS/nixpkgs/pull/318474 to apply your suggestion, thanks! I did not know about aliases.nix myself.
