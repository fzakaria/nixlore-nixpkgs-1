From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lavinmq: init at 2.4.1
Date: Sun, 21 Sep 2025 11:41:47 +0000
Message-ID: <418193.rc2366191581@nixpkgs.nixlore.dev>
In-Reply-To: <418193.rc2366185806@nixpkgs.nixlore.dev>
References: <418193@nixpkgs.nixlore.dev> <418193.rc2366185806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418193#discussion_r2366191581
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lavinmq/package.nix b/pkgs/by-name/la/lavinmq/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    cp ${elements-js} static/js/lib/web-components.min.js
> +    cp ${elements-css} static/js/lib/styles.min.css
> +  '';
> +
> +  # Tests are flaky
> +  doCheck = false;
> +
> +  # Default installCheckPhase fails.

Be aware that this package utilizes `buildCrystalPackage`, which supplies [its own `installCheckPhase`](https://github.com/NixOS/nixpkgs/blob/5c57386d1e7e79dc33c20f70bf9cc38808ab7d40/pkgs/development/compilers/crystal/build-package.nix#L196-L204) by default.
