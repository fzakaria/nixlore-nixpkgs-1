From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [Backport release-25.05] opencode: 0.0.46 -> 0.2.33
Date: Fri, 11 Jul 2025 15:24:56 +0000
Message-ID: <424150.rc2201016329@nixpkgs.nixlore.dev>
In-Reply-To: <424150.rc2200246748@nixpkgs.nixlore.dev>
References: <424150@nixpkgs.nixlore.dev> <424150.rc2200246748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424150#discussion_r2201016329
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -1,40 +1,187 @@
> [...]
> +    outputHashAlgo = "sha256";
> +    outputHashMode = "recursive";
> +  };
> +
> +  models-dev-data = fetchurl {
> +    url = "https://models.dev/api.json";
> +    sha256 = "sha256-igxQOC+Hz2FnXIW/S4Px9WhRuBhcIQIHO+7U8jHU1TQ=";
> +  };

I believe the current approach remains the simplest and most practical solution. Generating `api.json` directly from the repo would require building the project, and since `models.dev` is also built with Bun, this adds extra overhead—such as defining the FOD for `node_modules`, building the package, and extracting `api.json`. This introduces significant complexity just to obtain the file. Furthermore, the repo itself points to https://models.dev/api.json, so this method is effectively equivalent to fetching it from a GitHub release. Fetching the data from GitHub also doesn’t prevent the derivation from breaking if there are changes in `models.dev`, especially since there are no formal releases or tags. For these reasons, I don’t currently see a clear advantage over the existing approach. @GaetanLepage, what are your thoughts?
