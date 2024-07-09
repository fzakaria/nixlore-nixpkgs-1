From: "s0me1newithhand7s" <s0me1newithhand7s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pollymc-unwrapped: init at 8.0
Date: Tue, 09 Jul 2024 16:58:30 +0000
Message-ID: <325889.rc1670886291@nixpkgs.nixlore.dev>
In-Reply-To: <325889.patch.780f9a44e397@nixpkgs.nixlore.dev>
References: <325889@nixpkgs.nixlore.dev> <325889.patch.780f9a44e397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325889#discussion_r1670886291
X-GitHub-Login: s0me1newithhand7s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pollymc-unwrapped/package.nix b/pkgs/by-name/po/pollymc-unwrapped/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    ++ lib.optionals (msaClientID != null) [
> +      (lib.cmakeFeature "Launcher_MSA_CLIENT_ID" (toString msaClientID))
> +    ]
> +    ++ lib.optionals (lib.versionOlder kdePackages.qtbase.version "6") [
> +      (lib.cmakeFeature "Launcher_QT_VERSION_MAJOR" "5")
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      # they wrap our binary manually

i'll clarify this, if you don't mind?
1. `prismlauncher-unwrapped` - original binary and `package.nix` where from i've took this code - **IS** actual Prism Launcher that builds with `fetchFromGit` scenario. 
2. `prismlaucnher` - is just wrapping scenario for `prismlauncher-unwrapped`, so neither i neither Prism Launcher team wraps binary.
3. like Prism Launcher team I'll just create second package in case this package will be merged AND successfully build on local machines with proper `pollymc-unwrapped`, that will be named `pollymc`.
4. pls, don't think that i'm know what i do here, as i actually do not :D
