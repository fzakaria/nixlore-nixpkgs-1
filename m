From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miktex: init at 25.2
Date: Fri, 21 Mar 2025 08:28:30 +0000
Message-ID: <391729.rc2007078423@nixpkgs.nixlore.dev>
In-Reply-To: <391729.patch.3b5793deb59c@nixpkgs.nixlore.dev>
References: <391729@nixpkgs.nixlore.dev> <391729.patch.3b5793deb59c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391729#discussion_r2007078423
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/miktex/package.nix b/pkgs/by-name/mi/miktex/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +        --replace-fail "QT5" "QT6" \
> +        --replace-fail "qt5" "qt6"
> +
> +      substituteInPlace Programs/TeXAndFriends/omega/otps/source/outocp.c \
> +        --replace 'fprintf(stderr, s);' 'fprintf(stderr, "%s", s);'
> +    ''
> +    # This patch fix mismatch char types (signed int and unsigned int) on aarch64-linux platform.
> +    # Should not apply to other platforms otherwise the build will fail.

```suggestion
    # Should not be applied to other platforms otherwise the build will fail.
```
