From: "jtbx" <jtbx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: merge into single file
Date: Fri, 14 Jun 2024 23:30:32 +0000
Message-ID: <317845.rc1640452993@nixpkgs.nixlore.dev>
In-Reply-To: <317845.rc1639521310@nixpkgs.nixlore.dev>
References: <317845@nixpkgs.nixlore.dev> <317845.rc1639521310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317845#discussion_r1640452993
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dm/dmd/package.nix b/pkgs/by-name/dm/dmd/package.nix
> @@ -1,5 +1,216 @@
> [...]
> +  '';
> +
> +  preFixup = ''
> +    find $out/bin -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${dmdBin}/dmd '{}' +
> +  '';
> +
> +  disallowedReferences = [ dmdBootstrap ];
> +

Done, thanks!
