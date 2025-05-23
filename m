From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.s2: fix build
Date: Fri, 23 May 2025 14:30:41 +0000
Message-ID: <410080.rc2104723348@nixpkgs.nixlore.dev>
In-Reply-To: <410080.rc2104564896@nixpkgs.nixlore.dev>
References: <410080@nixpkgs.nixlore.dev> <410080.rc2104564896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410080#discussion_r2104723348
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -2127,6 +2130,17 @@ let
> [...]
> +        substituteInPlace configure \
> +          --replace-fail "PKGCONFIG_LIBS=\`pkg-config --libs absl_s2\`" 'PKGCONFIG_LIBS=" \
> +            -L${lib.getLib pkgs.abseil-cpp_202407}/lib \
> +            -labsl_flags_internal \
> +            -labsl_flags_reflection \
> +            -labsl_log_internal_check_op \
> +          "'
> +      '';

```
    s2 = old.s2.overrideAttrs (attrs: {
      preConfigure = ''
        substituteInPlace "configure" \
          --replace-fail "absl_s2" "absl_flags absl_check"
      '';
    });
```
with `pkg-config` added to native build inputs (nb: adding pkg-config removes the need for the old openssl override).
