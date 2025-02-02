From: "OleMussmann" <OleMussmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nps: init at 0.2.9
Date: Sun, 02 Feb 2025 20:29:52 +0000
Message-ID: <376969.rc1938573579@nixpkgs.nixlore.dev>
In-Reply-To: <376969.rc1938514245@nixpkgs.nixlore.dev>
References: <376969@nixpkgs.nixlore.dev> <376969.rc1938514245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376969#discussion_r1938573579
X-GitHub-Login: OleMussmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/nps/package.nix b/pkgs/by-name/np/nps/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "nps";
> +    tag = "v${version}";
> +    hash = "sha256-Q+Ih/nb0sseLNOfEGpVppqbxzHphQOkXbbXqqEgbAuY=";
> +  };
> +
> +  cargoHash = "sha256-LZS0jAV5eMRT/GDAPCqx82ItAgLMuVTF7A9SrOdU6ZI=";
> +
> +  nativeBuildInputs = [ nix ];

You are right, it's only needed during runtime and for tests. It's changed to `nativeCheckInputs` now.
