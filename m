From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-twister: init at 1.0.0
Date: Wed, 14 May 2025 07:54:58 +0000
Message-ID: <403332.rc2088311935@nixpkgs.nixlore.dev>
In-Reply-To: <403332.patch.17ae116c3e62@nixpkgs.nixlore.dev>
References: <403332@nixpkgs.nixlore.dev> <403332.patch.17ae116c3e62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403332#discussion_r2088311935
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-twister/package.nix b/pkgs/by-name/ta/taler-twister/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  # Patch code to use libmicrohttpd instead of gnunet-json
> +  # This is a temporary workaround until the upstream code is fixed
> +  postPatch = ''
> +    substituteInPlace src/twister/taler-twister-service.c \
> +      --replace-fail "gnunet_json" "gnunet_mhd" \
> +      --replace-fail "GNUNET_JSON" "GNUNET_MHD"
> +  '';

This is not needed anymore with version `1.0.0`

```suggestion
```
