From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nanonote: init at 1.4.1
Date: Fri, 23 Feb 2024 17:37:06 +0000
Message-ID: <282307.rc1500980770@nixpkgs.nixlore.dev>
In-Reply-To: <282307.patch.718242b69167@nixpkgs.nixlore.dev>
References: <282307@nixpkgs.nixlore.dev> <282307.patch.718242b69167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282307#discussion_r1500980770
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/nanonote/default.nix b/pkgs/applications/office/nanonote/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  buildPhase = ''
> +    cmake ..
> +  '';
> +
> +  installPhase = ''
> +    make install PREFIX=$out
> +  '';

Please add preBuild/postBuild and preInstall/postInstall hooks using runhook here. take `pkgs/applications/misc/tandoor-recipes/frontend.nix` as a example
