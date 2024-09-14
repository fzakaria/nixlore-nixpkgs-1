From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x2t: init at 8.3.2
Date: Sat, 14 Sep 2024 18:11:01 +0000
Message-ID: <338794.rc1759785181@nixpkgs.nixlore.dev>
In-Reply-To: <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
References: <338794@nixpkgs.nixlore.dev> <338794.patch.ea0b776f716a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338794#discussion_r1759785181
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
> @@ -59,202 +67,211 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # (but not as patch because line endings)
> +    substituteInPlace \
> +      --replace-fail "TRUE" "true" \
> +      UnicodeConverter/UnicodeConverter.cpp
> +
> +    substituteInPlace \
> +      --replace-fail "fprintf(_file, sParam.c_str());" "fprintf(_file, \"%s\", sParam.c_str());" \
> +      DesktopEditor/doctrenderer/nativecontrol.h

```suggestion
    substituteInPlace UnicodeConverter/UnicodeConverter.cpp \
      --replace-fail "TRUE" "true"
    substituteInPlace DesktopEditor/doctrenderer/nativecontrol.h \
      --replace-fail "fprintf(_file, sParam.c_str());" "fprintf(_file, \"%s\", sParam.c_str());"
```
