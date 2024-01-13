From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmtiles: init at 1.12.0
Date: Sat, 13 Jan 2024 10:34:22 +0000
Message-ID: <279791.rc1451443983@nixpkgs.nixlore.dev>
In-Reply-To: <279791.patch.250f6d5bbd51@nixpkgs.nixlore.dev>
References: <279791@nixpkgs.nixlore.dev> <279791.patch.250f6d5bbd51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279791#discussion_r1451443983
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmtiles/package.nix b/pkgs/by-name/pm/pmtiles/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  ldflags = [ "-s" "-w" "-X main.version=${version}" "-X main.commit=v${version}" ];
> +
> +  postInstall = ''
> +    mv $out/bin/go-pmtiles $out/bin/pmtiles
> +  '';
> +
> +  meta = with lib; {
> +    description = "The single-file utility for creating and working with PMTiles archives.";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes

please remove trailing coma
