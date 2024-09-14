From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Sat, 14 Sep 2024 18:17:52 +0000
Message-ID: <338794.rc1759785860@nixpkgs.nixlore.dev>
In-Reply-To: <338794.rc1741540694@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.rc1741540694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1759785860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -0,0 +1,344 @@
> [...]
> +    runHook preBuild
> +
> +    # https://github.com/onlyOFFICE/build_tools makes many assumptions,
> +    # so we do things 'manually' here...
> +
> +    substituteInPlace \
> +      Common/3dParty/icu/icu.pri \
> +      --replace-fail "ICU_MAJOR_VER = 58" "ICU_MAJOR_VER = 74"

```suggestion
      --replace-fail "ICU_MAJOR_VER = 58" "ICU_MAJOR_VER = ${icu.version}"
```
