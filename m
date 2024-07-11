From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Thu, 11 Jul 2024 20:04:20 +0000
Message-ID: <325540.rc1674625988@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1674444651@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1674444651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674625988
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -106,14 +117,28 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> +      isDarwin = stdenv.hostPlatform.isDarwin;
> +      isLinux = stdenv.hostPlatform.isLinux;
> +    in
> +    lib.concatStringsSep " " [
> +      (lib.optionalString (isx86_64) "-march=x86-64")
> +      (lib.optionalString (isAarch64 && isLinux) "-march=armv8.7-a")
> +      (lib.optionalString (mtune != "") "-mtune=${mtune}")
> +      (lib.optionalString (isDarwin) "-mcpu=native")

Yes looks much better; regarding the `hostPlatform` and the `cc-wrapper`, I'm seeing this:

```console
nix-repl> :lf nixpkgs
Added 15 variables.
nix-repl> legacyPackages.aarch64-darwin.hostPlatform.gcc.cpu
"apple-a13"
```

and this:

https://github.com/NixOS/nixpkgs/blob/6c12901eb4ccb5befc24543a110dc0865d72b62b/pkgs/build-support/cc-wrapper/default.nix#L253-L254
