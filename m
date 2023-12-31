From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maltego: init at 4.6.0
Date: Sun, 31 Dec 2023 11:21:35 +0000
Message-ID: <276997.rc1438867253@nixpkgs.nixlore.dev>
In-Reply-To: <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
References: <276997@nixpkgs.nixlore.dev> <276997.patch.4b1dcd356d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276997#discussion_r1438867253
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maltego/package.nix b/pkgs/by-name/ma/maltego/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  buildInputs = [ jre giflib ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share}
> +    chmod +x bin/maltego
> +    cp -aR . "$out/share/maltego/"

are you sure that we need everything there, seems like *a lot*? I'm quite certain we can at least delete `bin/maltego` after doing the makeWrapper thing because that doesn't appear to be a symlink.
