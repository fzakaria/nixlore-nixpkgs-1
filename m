From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sun, 06 Apr 2025 19:25:01 +0000
Message-ID: <396271.rc2030238406@nixpkgs.nixlore.dev>
In-Reply-To: <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev> <396271.patch.2304860b302a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#discussion_r2030238406
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedownloadmanager/package.nix b/pkgs/by-name/fr/freedownloadmanager/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/opt $out/share/applications $out/share/pixmaps
> +
> +    cp -r opt/freedownloadmanager $out/opt/
> +
> +    if [ -d usr/share/applications ]; then

I don't think it's nessecary to use an if here as cp errors out if it doesn't exist.
