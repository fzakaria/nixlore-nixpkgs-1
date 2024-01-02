From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.codeium: init at 1.6.13
Date: Tue, 02 Jan 2024 09:11:08 +0000
Message-ID: <278201.rc1439262212@nixpkgs.nixlore.dev>
In-Reply-To: <278201.rc1439185602@nixpkgs.nixlore.dev>
References: <278201@nixpkgs.nixlore.dev> <278201.rc1439185602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278201#discussion_r1439262212
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Exafunction";
> +    repo = "codeium.el";
> +    rev = "1.6.13";
> +    hash = "sha256-CjT21GhryO8/iM0Uzm/s/I32WqVo4M3tSlHC06iEDXA=";
> +  };
> +
> +  buildInputs = [ pkgs.codeium ];

It didn't cross my mind that they would collide.
You could change what `callPackage` injects as `codeium`, but given the naming collision I actually prefer it the way you've done it already because it's more clear.
