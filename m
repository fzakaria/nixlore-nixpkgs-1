From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Fri, 21 Nov 2025 16:57:30 +0000
Message-ID: <416436.rc2550406881@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2411521844@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2411521844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2550406881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-gui/package.nix b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    done
> +  '';
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/$pname $out/bin/.$pname-fhsenv
> +
> +    for app in plasticgui semanticmergetool gtkmergetool gluon; do
> +      makeWrapper $out/bin/.$pname-fhsenv $out/bin/$app \

We should never rely on pname like this. It is an anti pattern we are trying to get rid of.
