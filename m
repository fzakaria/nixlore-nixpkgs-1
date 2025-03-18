From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.topojson: init at 1.9; rdp,python312Package.simplification: init
Date: Tue, 18 Mar 2025 16:50:32 +0000
Message-ID: <329928.rc2001510316@nixpkgs.nixlore.dev>
In-Reply-To: <329928.patch.3881ad221c64@nixpkgs.nixlore.dev>
References: <329928@nixpkgs.nixlore.dev> <329928.patch.3881ad221c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329928#discussion_r2001510316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdp/package.nix b/pkgs/by-name/rd/rdp/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    cp ${./Cargo.lock} Cargo.lock
> +    chmod +w Cargo.lock # refuse to compile with permission error if unset
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/include
> +
> +    install -Dm644 include/header.h -t $out/include

That's a pretty standard location for such a header.
