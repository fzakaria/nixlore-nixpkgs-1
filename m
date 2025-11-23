From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Sun, 23 Nov 2025 20:49:49 +0000
Message-ID: <416436.rc2554314782@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2411521844@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2411521844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2554314782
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

Interpolating pname is not great as it only matches by accident. We have an issue for overuse of pname
