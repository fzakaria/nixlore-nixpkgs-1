From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corteza: init at 2024.9.2
Date: Thu, 26 Jun 2025 02:56:10 +0000
Message-ID: <419513.rc2167997838@nixpkgs.nixlore.dev>
In-Reply-To: <419513.rc2166583868@nixpkgs.nixlore.dev>
References: <419513@nixpkgs.nixlore.dev> <419513.rc2166583868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419513#discussion_r2167997838
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corteza/package.nix b/pkgs/by-name/co/corteza/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +      ''
> +      + lib.optionalString withLocales ''
> +        cp -r ${corteza-locale}/src/* pkg/locale/src/
> +      '';
> +
> +    subPackages = [ "cmd/corteza" ];
> +
> +    doCheck = false;

The package don't have tests but it still need some time to get through checkPhase.  I'll just remove this line in case in the future it gets tests.
