From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Mon, 29 Jan 2024 19:39:44 +0000
Message-ID: <277661.rc1470110629@nixpkgs.nixlore.dev>
In-Reply-To: <277661.patch.b960a217bd35@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev> <277661.patch.b960a217bd35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#discussion_r1470110629
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  propagatedBuildInputs = with python3.pkgs; [
> +    hidapi
> +    kmod
> +    setuptools
> +    toybox
> +  ];
> +
> +  # handheld-daemon contains a fork of the python module `hid`, so this hook

Are there any tests? If not, specify `doCheck = false;` explicitly with a comment.
