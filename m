From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: 1.2.0 -> 1.8.0
Date: Fri, 25 Jul 2025 02:41:17 +0000
Message-ID: <419533.rc2230017807@nixpkgs.nixlore.dev>
In-Reply-To: <419533.rc2226983021@nixpkgs.nixlore.dev>
References: <419533@nixpkgs.nixlore.dev> <419533.rc2226983021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419533#discussion_r2230017807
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

Actually, some improvements can be made here.
- We should copy the .next and public folders instead of symlinking them.
- They should automatically update to the binary version being executed (so you don't run Pangolin 1.7.3 with data from 1.5.1)
- There should be some way to skip the directory operations.

Maybe we should also deploy a basic config and call $EDITOR on it if the config doesn't exist.
