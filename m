From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] apparmor: 4.0.3 -> 4.1.0, rewrite
Date: Mon, 21 Apr 2025 07:49:59 +0000
Message-ID: <400430.rc2052092744@nixpkgs.nixlore.dev>
In-Reply-To: <400430.patch.eba90bba6633@nixpkgs.nixlore.dev>
References: <400430@nixpkgs.nixlore.dev> <400430.patch.eba90bba6633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400430#discussion_r2052092744
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apparmor-pam/package.nix b/pkgs/by-name/ap/apparmor-pam/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [
> +    libapparmor
> +    pam
> +  ];
> +
> +  postPatch = ''
> +    cd ./changehat/pam_apparmor
> +  '';

Use `sourceRoot = "${src.name}/changehat/pam_apparmor";`
