From: "wizardlink" <wizardlink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtsls: init at 0.2.3
Date: Thu, 10 Oct 2024 20:30:20 +0000
Message-ID: <319501.rc1796058927@nixpkgs.nixlore.dev>
In-Reply-To: <319501.rc1762615329@nixpkgs.nixlore.dev>
References: <319501@nixpkgs.nixlore.dev> <319501.rc1762615329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319501#discussion_r1796058927
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vt/vtsls/package.nix b/pkgs/by-name/vt/vtsls/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  sourceRoot = "${src.name}/packages/server";
> +
> +  npmDeps = importNpmLock {
> +    npmRoot = "${src}/packages/server";
> +    packageLock = lib.importJSON ./package-lock.json;
> +  };

Thank you very much for the insight @aciceri! Yes I had just created a lockfile myself, since I couldn't create one otherwise (as far as I knew).

I'm seeing this quite late however, so now there seems to be an official way to handle workspaces as @lxsymington mentioned promptly mentioned - I'll be looking into that now and follow up the PR with it if things go smooth.
