From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aegisub: 3.3.3 -> 11
Date: Tue, 03 Sep 2024 20:15:23 +0000
Message-ID: <337875.rc1742634222@nixpkgs.nixlore.dev>
In-Reply-To: <337875.patch.83a5df546b33@nixpkgs.nixlore.dev>
References: <337875@nixpkgs.nixlore.dev> <337875.patch.83a5df546b33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337875#discussion_r1742634222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
> @@ -1,158 +1,295 @@
> [...]
> +      'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
> +      'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"'
> +    substituteInPlace subprojects/wxWidgets/configure --replace-fail \
> +      "-framework System" "-lSystem"
> +    substituteInPlace subprojects/wxWidgets/build/cmake/files.cmake --replace-fail \
> +      "wx/thrimpl.cpp" ""
> +    meson subprojects packagefiles --apply wxWidgets
> +  '';

```suggestion
  postPatch = lib.optionalString stdenv.isDarwin ''
    cp -r --no-preserve=mode ${wxWidgets} subprojects/wxWidgets
    meson subprojects packagefiles --apply wxWidgets

    substituteInPlace subprojects/wxWidgets/configure \
      --replace-fail 'SEARCH_INCLUDE=' 'DUMMY_SEARCH_INCLUDE=' \
      --replace-fail 'SEARCH_LIB=' 'DUMMY_SEARCH_LIB='
      --replace-fail /usr /no-such-path \
      --replace-fail 'ac_cv_prog_SETFILE="/Developer/Tools/SetFile"' \
        'ac_cv_prog_SETFILE="${setfile}/bin/SetFile"' \
       --replace-fail "-framework System" "-lSystem"
    substituteInPlace subprojects/wxWidgets/build/cmake/files.cmake \
      --replace-fail "wx/thrimpl.cpp" ""

    meson subprojects packagefiles --apply wxWidgets
  '';
```
