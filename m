From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-call: init at 0.5.16; lk-jwt-service: init at main
Date: Thu, 23 May 2024 14:42:10 +0000
Message-ID: <300966.rc1611829156@nixpkgs.nixlore.dev>
In-Reply-To: <300966.patch.200a4b3a10c4@nixpkgs.nixlore.dev>
References: <300966@nixpkgs.nixlore.dev> <300966.patch.200a4b3a10c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300966#discussion_r1611829156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-call/package.nix b/pkgs/by-name/el/element-call/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  packageJSON = ./package.json;
> +
> +  prePatch = ''
> +    patch -i ${./name.patch}
> +  '';
> +
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = "${src}/yarn.lock";

That could be triggering IFD, you are sure it does not?
