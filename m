From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-hop: init at 2.17.0
Date: Sun, 21 Sep 2025 11:35:22 +0000
Message-ID: <397937.rc2366189231@nixpkgs.nixlore.dev>
In-Reply-To: <397937.patch.23b60a6fdb2f@nixpkgs.nixlore.dev>
References: <397937@nixpkgs.nixlore.dev> <397937.patch.23b60a6fdb2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397937#discussion_r2366189231
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apache-hop/package.nix b/pkgs/by-name/ap/apache-hop/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +  glib,
> +}:
> +
> +let
> +  version = "2.14.0";
> +  swtPkg = swt.override { jdk = jdk; };
> +  swtLibDir = lib.getLib swtPkg + "/lib";
> +  glibLibDir = lib.getLib glib + "/lib";

Do not set variables that will only be used once
