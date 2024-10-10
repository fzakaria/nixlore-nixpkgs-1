From: "Rot127" <Rot127@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rizin/Cutter: Add patch to disable PCRE2 JIT.
Date: Thu, 10 Oct 2024 13:21:27 +0000
Message-ID: <347699.rc1795420917@nixpkgs.nixlore.dev>
In-Reply-To: <347699.rc1795243852@nixpkgs.nixlore.dev>
References: <347699@nixpkgs.nixlore.dev> <347699.rc1795243852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347699#discussion_r1795420917
X-GitHub-Login: Rot127
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rizin/default.nix b/pkgs/development/tools/analysis/rizin/default.nix
> @@ -60,6 +60,7 @@ let rizin = stdenv.mkDerivation rec {
>      ./librz-wrapper-support.patch
>  
>      ./0001-fix-compilation-with-clang.patch
> +    ./0002-disable-pcre2-jit.patch

I think the relevant issue is https://github.com/NixOS/nixpkgs/issues/300056.
Because for anything else then NixOS it works fine.

If switching to PCRE 10.44 is the fix, it will be done when the new Cutter releases. But this might take a while.

The patch here is more of a blind(!) hotfix. Because it just disables JIT completely.

Can you give me any hint about the build issue? We could also instruct our users to build Cutter for themselves for the time being. But this would require simple build instructions IMHO.
