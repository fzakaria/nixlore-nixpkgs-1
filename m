From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gollama: 1.28.5 -> 1.33.0
Date: Mon, 21 Apr 2025 20:39:51 +0000
Message-ID: <400439.rc2052970889@nixpkgs.nixlore.dev>
In-Reply-To: <400439.rc2052962126@nixpkgs.nixlore.dev>
References: <400439@nixpkgs.nixlore.dev> <400439.rc2052962126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400439#discussion_r2052970889
X-GitHub-Login: GaetanLepage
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

> . Although this might be because some of the releases have `vv` in their tags (such as `vv1.33.0`): https://github.com/sammcj/gollama/tags.

Yes, this is definitely why. Just drop the flag, and we will adapt release by release.
