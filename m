From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hydrogram: init at 0.1.4
Date: Sat, 18 May 2024 21:56:38 +0000
Message-ID: <299966.rc1605902345@nixpkgs.nixlore.dev>
In-Reply-To: <299966.patch.5bd3eeba769d@nixpkgs.nixlore.dev>
References: <299966@nixpkgs.nixlore.dev> <299966.patch.5bd3eeba769d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299966#discussion_r1605902345
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hydrogram/default.nix b/pkgs/development/python-modules/hydrogram/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "hydrogram"
> +    "hydrogram.errors"
> +    "hydrogram.types"
> +  ];
> +

Add a update script so r-ryantm can try to update the package. It's easier to maintain later and updates can be deployed much faster.

`passthru.updateScript = gitUpdater { rev-prefix = "v"; };`

should do the trick.
