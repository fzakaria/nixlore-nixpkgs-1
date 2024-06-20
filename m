From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ophcrack-gui: init at 3.8.0
Date: Thu, 20 Jun 2024 20:48:27 +0000
Message-ID: <290496.rc1648114194@nixpkgs.nixlore.dev>
In-Reply-To: <290496.rc1647339896@nixpkgs.nixlore.dev>
References: <290496@nixpkgs.nixlore.dev> <290496.rc1647339896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290496#discussion_r1648114194
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +, openssl
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "ophcrack";
> +  version = "3.8.0";
> +
> +  src = fetchurl {

yes, that a great example.

you can add `enableGui` parameter to this derivation ( have it disabled by default )
then remove/rename ophcrack-cli to ophcrack-gui, and all it will do `ophcrack.override { enableGuui = true; }`
