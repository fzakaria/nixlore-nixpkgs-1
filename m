From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libfprint-2-tod1-broadcom: init at 5.12.018
Date: Sun, 21 Jul 2024 15:43:45 +0000
Message-ID: <326272.rc1685766582@nixpkgs.nixlore.dev>
In-Reply-To: <326272.rc1685732143@nixpkgs.nixlore.dev>
References: <326272@nixpkgs.nixlore.dev> <326272.rc1685732143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326272#discussion_r1685766582
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +    dontBuild = true;
> +
> +    installPhase = ''
> +      mkdir $out
> +      cp -r . $out
> +    '';
> +  };

Indeed, not at all… I removed the unnecessary `unpacked` derivation and use `src` directly instead, which gets a proper name in the store via the `pname` and `version` attributes that I added.
