From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ares: 1.27.0 -> 1.34.4
Date: Sun, 26 Jan 2025 15:16:11 +0000
Message-ID: <373097.rc1929797934@nixpkgs.nixlore.dev>
In-Reply-To: <373097.patch.c61f629dd9d3@nixpkgs.nixlore.dev>
References: <373097@nixpkgs.nixlore.dev> <373097.patch.c61f629dd9d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373097#discussion_r1929797934
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/c-ares/default.nix b/pkgs/development/libraries/c-ares/default.nix
> @@ -50,6 +48,10 @@ stdenv.mkDerivation rec {
>      curl = (curl.override { c-aresSupport = true; }).tests.withCheck;
>    };
>  
> +  preFixup = lib.optionalString withCMake ''
> +    sed -i 's,''${prefix}/,,g' $out/lib/pkgconfig/libcares.pc

```suggestion
    substituteInPlace $out/lib/pkgconfig/libcares.pc --replace-fail \''${prefix} ""
```
Not 100% certain the dollar is escaped correctly
