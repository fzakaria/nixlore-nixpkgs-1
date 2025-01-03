From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.clang: remove -nostdlibinc flag
Date: Fri, 03 Jan 2025 18:57:01 +0000
Message-ID: <370180.rc1902075897@nixpkgs.nixlore.dev>
In-Reply-To: <370180.rc1902073643@nixpkgs.nixlore.dev>
References: <370180@nixpkgs.nixlore.dev> <370180.rc1902073643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370180#discussion_r1902075897
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -639,7 +639,7 @@ stdenvNoCC.mkDerivation {
>      # no `/usr/include`, there’s essentially no risk to dropping
>      # the flag there. See discussion in NixOS/nixpkgs#191152.
>      #
> -    + optionalString ((cc.isClang or false) && !targetPlatform.isDarwin) ''
> +    + optionalString ((cc.isClang or false) && !(cc.isROCm or false) && !targetPlatform.isDarwin) ''

Offload code is treated as an auxiliary arch and doesn't fit into the current cross machinery.

eg:

host, target = x86-64
auxiliary-targets = [gfx908, gfx90a, ...]

auxiliary target code objects are embedded in the same output library/bin in a separate section.
