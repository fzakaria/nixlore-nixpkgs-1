From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Fri, 08 Aug 2025 06:45:19 +0000
Message-ID: <422076.rc2262080380@nixpkgs.nixlore.dev>
In-Reply-To: <422076.rc2203029222@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.rc2203029222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2262080380
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme/webserver.nix b/nixos/tests/acme/webserver.nix
> @@ -2,7 +2,7 @@
>    serverName,
>    group,
>    baseModule,
> -  domain ? "example.test",
> +  domain,

Because all the specific tests *need* to know the domain as their integration points into the test refer to them but there's no way to access that variable for integration points so I opted to have it set at the higher level in `nixos/tests/acme/default.nix`.
