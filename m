From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenere: init at 0.11.2
Date: Tue, 10 Dec 2024 06:06:37 +0000
Message-ID: <363556.rc1877403042@nixpkgs.nixlore.dev>
In-Reply-To: <363556.rc1876875091@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev> <363556.rc1876875091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556#discussion_r1877403042
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/tenere/package.nix b/pkgs/by-name/te/tenere/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  };
> +  cargoHash = "sha256-szYiPunSgnzSXkkYL2xPgieF2ArkTjDjCAfN8OGmZeQ=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  CARGO_PROFILE_RELEASE_LTO = "fat";
> +  CARGO_PROFILE_RELEASE_STRIP = "true";
> +  CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";

I believe its enabled by upstream here:
https://github.com/pythops/tenere/blob/0f3181ab23066aa69aa4fec387a7e16578078179/Cargo.toml#L36-L39

🤔 

I suppose declaring them in the package.nix is just redundant?
