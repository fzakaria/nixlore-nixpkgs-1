From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 04 Jan 2024 08:52:47 +0000
Message-ID: <278454.rc1441486912@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1440448157@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1440448157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1441486912
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/mealie/default.nix b/pkgs/servers/web-apps/mealie/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +      '';
> +
> +      installPhase = ''
> +        runHook preInstall
> +        mv deps/${old.pname}/dist $out
> +        runHook postInstall
> +      '';
> +    });

I honestly cannot explain you what happens here, I just figured out a way to get my ReactJS / VueJS compilation working in Nix (as I didn't have any `main.js` output using the base setup), and this abomination was the result.
Maybe because I don't know JS ecosystem at all, just trying to build the apps :sweat_smile: 

I looked at the implementation done in `tandoor-recipes` and that seams to work well !
