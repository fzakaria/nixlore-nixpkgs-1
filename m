From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcld: init at 0.40.0
Date: Mon, 12 May 2025 18:18:54 +0000
Message-ID: <404991.rc2085208678@nixpkgs.nixlore.dev>
In-Reply-To: <404991.rc2078139698@nixpkgs.nixlore.dev>
References: <404991@nixpkgs.nixlore.dev> <404991.rc2078139698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404991#discussion_r2085208678
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tc/tcld/package.nix b/pkgs/by-name/tc/tcld/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  vendorHash = "sha256-GOko8nboj7eN4W84dqP3yLD6jK7GA0bANV0Tj+1GpgY=";
> +  ldFlags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  # FIXME: Remove after https://github.com/temporalio/tcld/pull/447 lands.
> +  patches = [ ./compgen.patch ];

reasonable enough; normally we prefer fetchpatch, but I think vendoring a one line patch is fine.
