From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Wed, 08 Oct 2025 18:04:12 +0000
Message-ID: <416436.rc2414636133@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2411521844@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2411521844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2414636133
X-GitHub-Login: musjj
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

Just to clarify `$out/bin/$pname` was not provided by the original package, but created by `buildFHSEnv` itself:

https://github.com/NixOS/nixpkgs/blob/f648895718d9c2e9f25c9ae66248b103595e41b9/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L21

https://github.com/NixOS/nixpkgs/blob/f648895718d9c2e9f25c9ae66248b103595e41b9/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L359

Shouldn't it be safe to rely on `$pname` here, since we essentially have full control of it?
