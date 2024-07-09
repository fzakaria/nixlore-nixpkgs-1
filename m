From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Tue, 09 Jul 2024 12:59:05 +0000
Message-ID: <325545.rc1670487621@nixpkgs.nixlore.dev>
In-Reply-To: <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1670487621
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/package.nix b/pkgs/by-name/se/seagoat/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      sha256 = "sha256-bfOtX13ml9qkN+REXIbHNgTmvBON0NwPrFVmSqTmsD4=";
> +    };
> +    doCheck = false;
> +  };
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/seagoat-server \
> +      --prefix PATH : "${pkgs.ripgrep}/bin"

You can import `ripgrep` directly (to avoid using `pkgs`) ?
