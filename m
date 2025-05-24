From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyglassmc-language-server: init at 0.4.40
Date: Sat, 24 May 2025 23:56:47 +0000
Message-ID: <410665.rc2106040708@nixpkgs.nixlore.dev>
In-Reply-To: <410665.patch.ca9179ea9e7e@nixpkgs.nixlore.dev>
References: <410665@nixpkgs.nixlore.dev> <410665.patch.ca9179ea9e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410665#discussion_r2106040708
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spyglassmc-language-server/package.nix b/pkgs/by-name/sp/spyglassmc-language-server/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # https://github.com/SpyglassMC/Spyglass/pull/1819
> +  patches = [ ./language-server-build-script.patch ];
> +
> +  npmDepsHash = "sha256-0xjjRqCjaLL6YAgNE5X5wDCL7C+E/ssZ4qFZ+Ey/Wmg=";
> +
> +  npmWorkspace = "packages/language-server";
> +
> +  # TODO: make this work!

This means I'll need to add a patch to add wireit into the devDependencies of every package.

But I guess this doesn't really mean anything because `npm prune` is being run regardless and this doesn't reduce downloads.
