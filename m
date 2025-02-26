From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: 2.8 -> 2.10
Date: Wed, 26 Feb 2025 19:47:31 +0000
Message-ID: <348116.rc1972288636@nixpkgs.nixlore.dev>
In-Reply-To: <348116.patch.031bb6a8eb42@nixpkgs.nixlore.dev>
References: <348116@nixpkgs.nixlore.dev> <348116.patch.031bb6a8eb42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348116#discussion_r1972288636
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fop/package.nix b/pkgs/by-name/fo/fop/package.nix
> @@ -1,60 +1,43 @@
> [...]
> -      url = "https://github.com/apache/xmlgraphics-fop/commit/d96ba9a11710d02716b6f4f6107ebfa9ccec7134.patch";
> -      hash = "sha256-zmUA1Tq6iZtvNECCiXebXodp6AikBn10NTZnVHpPMlw=";
> -    })
> -  ];
> +  # Note: the hash changes if we disable/enable testing
> +  mvnHash = "sha256-J4SgJfd6gdMMJetrzDhXgIhVgpsZJ+kXDdA97PAoW/A=";
> +
> +  mvnParameters = "-DskipTests";

```suggestion
  mvnHash = "sha256-ohmSvZKVSSZIvxvOTBjP1DdF3aOq2+hpTby++FvjqpY=";
  buildOffline = true;

  doCheck = false;
```
