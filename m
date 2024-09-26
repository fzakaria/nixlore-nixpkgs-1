From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.dmt-core: init at 2.1.0
Date: Thu, 26 Sep 2024 16:15:41 +0000
Message-ID: <336002.rc1777396510@nixpkgs.nixlore.dev>
In-Reply-To: <336002.patch.26f54e81f9e7@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev> <336002.patch.26f54e81f9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002#discussion_r1777396510
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    rev = "b800153e84a8a640b07048d580fabafc25bbc841";
> +    hash = "sha256-NKiJrXnxwghNYtKL4s3YjvQd/r3QWe5saCYp4N4aQ8w=";
> +  };
> +
> +  format = "other";
> +
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = "${src}/Cargo.lock";

This is Import From Derivation and won't evaluate on hydra. Try to upload Cargo.lock instead.
