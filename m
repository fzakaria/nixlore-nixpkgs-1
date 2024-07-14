From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-24.05] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Sun, 14 Jul 2024 13:36:30 +0000
Message-ID: <327102.rc1677137201@nixpkgs.nixlore.dev>
In-Reply-To: <327102.patch.246949ff4e3f@nixpkgs.nixlore.dev>
References: <327102@nixpkgs.nixlore.dev> <327102.patch.246949ff4e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327102#discussion_r1677137201
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -105,15 +106,13 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>  
>    env.NIX_LDFLAGS = lib.concatStringsSep " " (finalAttrs.darwinLdFlags ++ finalAttrs.metalLdFlags);
>  
> -  env.NIX_CFLAGS_COMPILE =
> -    lib.optionalString (march != "") "-march=${march}" + lib.optionalString (mtune != "") "-mtune=${mtune}";

```suggestion
  env.NIX_CFLAGS_COMPILE =
    lib.optionalString (march != "")
      (lib.warn "koboldcpp: the march argument is only kept for compatibility; use overrideAttrs intead"
       "-march=${march}")
     + lib.optionalString (mtune != "")
       (lib.warn "koboldcpp: the mtune argument is only kept for compatibility; use overrideAttrs intead"
        "-mtune=${mtune}");
```

(excuse the formatting, I used the web interface...)
