From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] c2000-cgt: init at 22.6.1.LTS
Date: Tue, 17 Dec 2024 21:06:33 +0000
Message-ID: <359673.rc1889221964@nixpkgs.nixlore.dev>
In-Reply-To: <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
References: <359673@nixpkgs.nixlore.dev> <359673.patch.b1a3374533d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359673#discussion_r1889221964
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c2/c2000-cgt/package.nix b/pkgs/by-name/c2/c2000-cgt/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +let
> +  fhs = buildFHSEnv {
> +    name = "fhs-shell";
> +  };
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "cgt_c2000";

Ok, looks good so far, except for one inconsistency:
- the folder name says "c2000-cgt"
- the commit message says "2000-cgt"
- the pname says "cgt_c2000"

I think it should be c2000-cgt in all 3 cases.
