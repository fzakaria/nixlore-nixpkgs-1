From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-mcp-server init at 0.1.0
Date: Wed, 25 Jun 2025 21:11:43 +0000
Message-ID: <420036.rc2167642539@nixpkgs.nixlore.dev>
In-Reply-To: <420036.patch.888063577c3f@nixpkgs.nixlore.dev>
References: <420036@nixpkgs.nixlore.dev> <420036.patch.888063577c3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420036#discussion_r2167642539
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-mcp-server/package.nix b/pkgs/by-name/te/terraform-mcp-server/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "-X main.version=${version}"
> +    "-X main.commit=${src.rev}"
> +  ];
> +
> +  subPackages = [ "cmd/terraform-mcp-server" ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/${pname}

Reusing `pname` is usually not advised.
