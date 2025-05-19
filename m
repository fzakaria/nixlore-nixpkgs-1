From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conky: 1.19.6 -> 1.22.1, fix cross and docs, and modernize
Date: Mon, 19 May 2025 16:23:33 +0000
Message-ID: <400497.rc2096100095@nixpkgs.nixlore.dev>
In-Reply-To: <400497.patch.cefebce00315@nixpkgs.nixlore.dev>
References: <400497@nixpkgs.nixlore.dev> <400497.patch.cefebce00315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400497#discussion_r2096100095
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
> @@ -166,46 +159,49 @@ stdenv.mkDerivation rec {
> [...]
> -
> -  doCheck = true;
> -
> -  meta = with lib; {
> +  cmakeFlags = [
> +    (lib.cmakeBool "REPRODUCIBLE_BUILD" true)
> +    (lib.cmakeBool "RELEASE" true)
> +    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)

```suggestion
    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
```

i believe `finalAttrs.finalPackage.doCheck` is actual, computed `doCheck` and using that here should let you remove the explicit `doCheck = stdenv.buildPlatform.canExecute ...` further down.
