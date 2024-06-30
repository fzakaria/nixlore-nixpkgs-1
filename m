From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ultraleap-hand-tracking: init
Date: Sun, 30 Jun 2024 20:49:12 +0000
Message-ID: <310138.rc1660306133@nixpkgs.nixlore.dev>
In-Reply-To: <310138.patch.450780cb341a@nixpkgs.nixlore.dev>
References: <310138@nixpkgs.nixlore.dev> <310138.patch.450780cb341a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310138#discussion_r1660306133
X-GitHub-Login: Pandapip1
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

Is there any reason you're using `install -d` + `cp` instead of either `mkdir -p` + `cp` or a single `install` command?
