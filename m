From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.2.0 -> 1.8.0
Date: Thu, 24 Jul 2025 04:05:07 +0000
Message-ID: <419533.rc2227279257@nixpkgs.nixlore.dev>
In-Reply-To: <419533.rc2226983021@nixpkgs.nixlore.dev>
References: <419533@nixpkgs.nixlore.dev> <419533.rc2226983021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419533#discussion_r2227279257
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
> @@ -35,32 +64,99 @@ buildNpmPackage rec {
> [...]
> +           )
> +         } && command ${placeholder "out"}/bin/migrate-pangolin-database'";
> +    in
> +    lib.concatMapStrings
> +      (
> +        attr:
> +        "makeWrapper $out/share/pangolin/dist/${attr.mjs}.mjs $out/bin/${attr.command} ${
> +          variablesMapped (attr.mjs == "server")

I wanted to allow non-NixOS users to be able to run Pangolin with as little config as possible. The wrapper allows users to just `nix run nixpkgs#pangolin` and it'll work.
