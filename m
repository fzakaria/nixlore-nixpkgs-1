From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordpass: init at 5.19.3
Date: Thu, 18 Apr 2024 16:21:36 +0000
Message-ID: <304807.rc1571049915@nixpkgs.nixlore.dev>
In-Reply-To: <304807.rc1571030600@nixpkgs.nixlore.dev>
References: <304807@nixpkgs.nixlore.dev> <304807.rc1571030600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304807#discussion_r1571049915
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  name = "nordpass";
> +  targetPkgs = pkgs: (deps pkgs) ++ [ thisPackage ];
> +  runScript = "nordpass";
> +
> +  extraInstallCommands = ''
> +    mkdir -p "$out/share"
> +    cp -r ${thisPackage}/share/* "$out/share/"
> +  '';

I was wondering if this should have meta attributes! Thanks. will do.
