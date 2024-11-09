From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openwebrxplus: init at 1.2.70
Date: Sat, 09 Nov 2024 19:53:01 +0000
Message-ID: <347566.rc1835508223@nixpkgs.nixlore.dev>
In-Reply-To: <347566.patch.84733506970a@nixpkgs.nixlore.dev>
References: <347566@nixpkgs.nixlore.dev> <347566.patch.84733506970a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347566#discussion_r1835508223
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openwebrxplus/package.nix b/pkgs/by-name/op/openwebrxplus/package.nix
> @@ -0,0 +1,279 @@
> [...]
> +    hardeningDisable = lib.optional stdenv.isAarch64 "format";
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/jketterl/csdr";
> +      description = "Simple DSP library and command-line tool for Software Defined Radio";
> +      license = licenses.gpl3Only;
> +      platforms = platforms.unix;
> +      broken = stdenv.isDarwin;

```suggestion
      broken = stdenv.hostPlatform.isDarwin;
```
