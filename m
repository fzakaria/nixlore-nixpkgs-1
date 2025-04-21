From: "josephst" <josephst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: 1.28.5 -> 1.33.0
Date: Mon, 21 Apr 2025 20:38:18 +0000
Message-ID: <400439.rc2052969446@nixpkgs.nixlore.dev>
In-Reply-To: <400439.rc2052962126@nixpkgs.nixlore.dev>
References: <400439@nixpkgs.nixlore.dev> <400439.rc2052962126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400439#discussion_r2052969446
X-GitHub-Login: josephst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gollama/package.nix b/pkgs/by-name/go/gollama/package.nix
> @@ -2,42 +2,36 @@
> [...]
> -  ];
> -
> -  versionCheckProgramArg = "-v";
> +  passthru.updateScript = nix-update-script {
> +    extraArgs = [
> +      "--version-regex"
> +      "v(.*)"
> +    ];

If I run without the `--version-regex` flag it puts the `v` back in the version string. i.e. `v1.33.0` instead of `1.33.0`. Although this might be because some of the releases have `vv` in their tags (such as `vv1.33.0`): https://github.com/sammcj/gollama/tags.
