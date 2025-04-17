From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyrange: init at 0.3.2
Date: Thu, 17 Apr 2025 08:18:15 +0000
Message-ID: <397534.rc2048474298@nixpkgs.nixlore.dev>
In-Reply-To: <397534.patch.8a3723817b26@nixpkgs.nixlore.dev>
References: <397534@nixpkgs.nixlore.dev> <397534.patch.8a3723817b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397534#discussion_r2048474298
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyrange/package.nix b/pkgs/by-name/ti/tinyrange/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "tinyrange";
> +    repo = "tinyrange";
> +    tag = "v${finalAttrs.version}";
> +
> +    # Remove the experimental directory; it messes with the build

Would better to remove in `postPatch` or `preBuild` of the package, if it's not something like case-sensitivity.
