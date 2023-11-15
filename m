From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wordlists: refactor
Date: Wed, 15 Nov 2023 20:04:26 +0000
Message-ID: <267555.rc1394734983@nixpkgs.nixlore.dev>
In-Reply-To: <267555.patch.198106a3d78c@nixpkgs.nixlore.dev>
References: <267555@nixpkgs.nixlore.dev> <267555.patch.198106a3d78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267555#discussion_r1394734983
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wo/wordlists/package.nix b/pkgs/by-name/wo/wordlists/package.nix
> @@ -1,45 +1,61 @@
> [...]
> +        "$out"
> +      ] [
> +        (map (p: ''-path "${p}"''))
> +        (builtins.concatStringsSep " -o ")
> +      ];
> +    in ''
> +      find $out -type d ! \( ${pathsToKeep} \) -printf "rm -r \"%p\" 2>/dev/null || true\n" | sh
> +    '';

isn't the only path we want to keep `"$out/share/wordlists/*"`?
and the find scirpt part is a mildly terrifying 🙈
