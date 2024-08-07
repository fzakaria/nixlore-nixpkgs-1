From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwe-client-cli: init at 0.3.2
Date: Wed, 07 Aug 2024 10:22:08 +0000
Message-ID: <332936.rc1706761732@nixpkgs.nixlore.dev>
In-Reply-To: <332936.patch.f242ac49c810@nixpkgs.nixlore.dev>
References: <332936@nixpkgs.nixlore.dev> <332936.patch.f242ac49c810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332936#discussion_r1706761732
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cw/cwe-client-cli/package.nix b/pkgs/by-name/cw/cwe-client-cli/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    librsvg
> +    libsoup
> +  ];
> +in rustPlatform.buildRustPackage {
> +  pname = "cwe-client-cli";
> +  version = "0.2.0";
> +  buildInputs = libraries;
> +  nativeBuildInputs = libraries;

There's no need to duplicate all `buildInputs` in `nativeBuildInputs`. It's best to drop the `libraries` list and have two separate lists: one for `buildInputs` for most of your dependencies, and a smaller one for `nativeBuildInputs`, which only has the dependencies that will be run in the build itself, such as `pkg-config`.
