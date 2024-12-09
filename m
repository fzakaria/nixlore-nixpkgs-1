From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tenere: init at 0.11.2
Date: Mon, 09 Dec 2024 22:53:23 +0000
Message-ID: <363556.rc1876875091@nixpkgs.nixlore.dev>
In-Reply-To: <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
References: <363556@nixpkgs.nixlore.dev> <363556.patch.f6e3bac0a018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363556#discussion_r1876875091
X-GitHub-Login: getchoo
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

I don't think we should enable these if upstream doesn't by default -- especially when the fat LTO can be so taxing
