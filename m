From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awatcher: init at 0.3.0
Date: Fri, 05 Jul 2024 11:33:10 +0000
Message-ID: <287858.rc1666698307@nixpkgs.nixlore.dev>
In-Reply-To: <287858.rc1665444084@nixpkgs.nixlore.dev>
References: <287858@nixpkgs.nixlore.dev> <287858.rc1665444084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287858#discussion_r1666698307
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/awatcher/package.nix b/pkgs/by-name/aw/awatcher/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ openssl ];
> +
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [ ]
> +    ++ lib.optional gnomeSupport "gnome"
> +    ++ lib.optional kwinSupport "kwin_window";
> +

If there are no extra dependencies, we might as well always build the full package
