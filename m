From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxqt-panel-profiles: init at 1.1
Date: Tue, 14 Jan 2025 20:32:36 +0000
Message-ID: <368665.rc1915563270@nixpkgs.nixlore.dev>
In-Reply-To: <368665.patch.eeb060be62ee@nixpkgs.nixlore.dev>
References: <368665@nixpkgs.nixlore.dev> <368665.patch.eeb060be62ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368665#discussion_r1915563270
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lx/lxqt-panel-profiles/package.nix b/pkgs/by-name/lx/lxqt-panel-profiles/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = version;
> +    hash = "sha256-YGjgTLodVTtDzP/SOEg+Ehf1LYggTnG1H1rN5m1jaNM=";
> +  };
> +
> +  installPhase = ''
> +    mkdir $out
> +    mv usr $out/usr
> +  '';

Please put installPhase after postPatch - to put them "in order" of how the phases happen during build.
