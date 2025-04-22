From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/hyprland:_bump_of_nixpkgs_causes_`error:_=E2=80=98mkI?= =?utf-8?q?f=E2=80=99_called_with_a_non-Boolean_condition`?=
Date: Tue, 22 Apr 2025 23:10:05 +0000
Message-ID: <400287.c2822672286@nixpkgs.nixlore.dev>
In-Reply-To: <400287@nixpkgs.nixlore.dev>
References: <400287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400287#issuecomment-2822672286
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Found the culprit: [ae711c3](https://github.com/NixOS/nixpkgs/commit/ae711c3e33a9143e92cb1108b537321a365947f6) (while glancing over [60e405b...3b5d63c](https://github.com/NixOS/nixpkgs/compare/60e405b241edb6f0573f3d9f944617fe33ac4a73...3b5d63ccaed2b178edc7d3278c5c6ffa625be8d1))
> 
> [@getchoo](https://github.com/getchoo) explain yourself, please

I think the PR and linked issue explain why this was implemented in the way it was

The breakage here comes from the (IMO totally reasonable) assumption `enableWlrPortal` is a boolean. This is true in all cases except the Hyprland module, where for whatever reason, a `lib.mkDefault` expression [is passed](https://github.com/NixOS/nixpkgs/blob/26d499fc9f1d567283d5d56fcf367edd815dba1d/nixos/modules/programs/wayland/hyprland.nix#L118) when making a primitive `import` of the changed file. This is a good example as to why module system structures and language primitives shouldn't be mixed, as they're [quite different in their effects](https://wiki.nixos.org/wiki/The_Nix_Language_versus_the_NixOS_Module_System)

This seems to have already been fixed in https://github.com/NixOS/nixpkgs/pull/394858, but remains in the stable branch due to it not being backported; https://github.com/NixOS/nixpkgs/pull/400957 has been made to now do that
