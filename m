From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Sun, 05 Jan 2025 10:48:58 +0000
Message-ID: <310138.rc1903244615@nixpkgs.nixlore.dev>
In-Reply-To: <310138.rc1660306133@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.rc1660306133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1903244615
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix b/pkgs/by-name/ul/ultraleap-hand-tracking-service/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  dontBuild = true;
> +
> +  outputs = [ "out" "dev" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -d $out/bin

Not really any reason. I personally like using `install` where convenient, but as we are copying a lot of files around, `cp -Tr` was a better choice here IMO.
