From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblapin: init at 0-unstable-2024-05-20
Date: Mon, 20 May 2024 23:58:09 +0000
Message-ID: <313069.rc1607415158@nixpkgs.nixlore.dev>
In-Reply-To: <313069.rc1606452171@nixpkgs.nixlore.dev>
References: <313069@nixpkgs.nixlore.dev> <313069.rc1606452171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313069#discussion_r1607415158
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/liblapin/package.nix b/pkgs/by-name/li/liblapin/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    rm -rf src/camera
> +
> +    substituteInPlace Makefile \
> +      --replace-fail "/bin/echo" "echo"
> +  '';
> +
> +  enableParallelBuilding = true;
> +  hardeningDisable = [ "fortify" ];

not necessarily, but it avoid extra warning from nix hardening profile, de to `write` calls return value being unused.
