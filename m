From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.2.0 -> 1.8.0
Date: Thu, 24 Jul 2025 00:06:16 +0000
Message-ID: <419533.rc2226983021@nixpkgs.nixlore.dev>
In-Reply-To: <419533.patch.0e85afdad01e@nixpkgs.nixlore.dev>
References: <419533@nixpkgs.nixlore.dev> <419533.patch.0e85afdad01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419533#discussion_r2226983021
X-GitHub-Login: NickCao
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

Why's constructing the command line flags done here not in the nixos module?
