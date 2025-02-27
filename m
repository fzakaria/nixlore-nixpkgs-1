From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 27 Feb 2025 11:53:10 +0000
Message-ID: <385143.rc1973430682@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.8ecffc1fc037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1973430682
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -1,12 +1,84 @@
>  {

The name _desync_ has a negative connotation for me, as I associate it with something like an electrical breakdown of sorts, but clearly this feature is intended to be useful.

The way I would conceptualize this feature is
1. The NixOS configuration consists of multiple inputs
2. The inputs can move independently, or perhaps in a constrained manner where some inputs are not allowed to be newer than the main input (the `nixpkgs` for NixOS)
3. Progression of updates is gated by certain checks
4. Configuring these inputs in conjunction with Nixpkgs and/or NixOS concepts is nice and useful, i.e. setting up an overlay, perhaps even replace a NixOS module with `disabledModules`, for the daring.

Maybe that's a bit more general and capable than what's implemented, but that's ok.

It's tricky to find a short name that does justice to all these aspects, but depending on where the emphasis should be, Here's some possible alternatives:
- selection
- gate
- signal / pulse (making the feature itself a multiplexer, but let's name it after the parts we're configuring, not the behavior)
- track / lane

I hope you're open to a different name, and that my ramblings are useful somehow.
