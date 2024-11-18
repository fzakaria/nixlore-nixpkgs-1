From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mobroute, Mobsql, Transito: init at 0.5.0
Date: Mon, 18 Nov 2024 13:52:30 +0000
Message-ID: <319598.rc1846627079@nixpkgs.nixlore.dev>
In-Reply-To: <319598.patch.abb144839fb0@nixpkgs.nixlore.dev>
References: <319598@nixpkgs.nixlore.dev> <319598.patch.abb144839fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319598#discussion_r1846627079
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mobroute/package.nix b/pkgs/by-name/mo/mobroute/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  proxyVendor = true;
> +
> +  vendorHash = "sha256-meOYwLTkBAq7G0r9H5GtaT78Ztlxgo3Sfis/qwdC2dQ=";
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    go build -o $GOPATH/bin/${pname} -tags=sqlite_math_functions -buildvcs=false cli/mobroutecli.go

Do not use pname

#277994
