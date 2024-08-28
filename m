From: "aqrln" <aqrln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {prisma,prisma-engines}: 5.16.1 -> 5.18.0
Date: Wed, 28 Aug 2024 08:58:45 +0000
Message-ID: <337521.rc1734284020@nixpkgs.nixlore.dev>
In-Reply-To: <337521.patch.dcbcaee4cf05@nixpkgs.nixlore.dev>
References: <337521@nixpkgs.nixlore.dev> <337521.patch.dcbcaee4cf05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337521#discussion_r1734284020
X-GitHub-Login: aqrln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma/package.nix b/pkgs/by-name/pr/prisma/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +    hash = "sha256-lgdJk7HCfX3cAvdEI8xG/IVBiLWezdUN0q+e/0LtVUQ=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    jq --arg version $version '.version = $version' packages/cli/package.json > packages/cli/package.json.new
> +    mv packages/cli/package.json.new packages/cli/package.json

Should we patch the other `package.json` files too just in case?
