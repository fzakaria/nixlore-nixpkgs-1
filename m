From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plasticscm-{theme,client-{core,gui}}: init at 11.0.16.9791
Date: Wed, 08 Oct 2025 17:49:46 +0000
Message-ID: <416436.rc2414604732@nixpkgs.nixlore.dev>
In-Reply-To: <416436.rc2408329492@nixpkgs.nixlore.dev>
References: <416436@nixpkgs.nixlore.dev> <416436.rc2408329492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416436#discussion_r2414604732
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plasticscm-client-gui/package.nix b/pkgs/by-name/pl/plasticscm-client-gui/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    mkdir -p $out/share/applications
> +    for entry in ${plasticscm-client-gui-unwrapped}/share/applications/*; do
> +      substitute $entry $out/share/applications/$(basename $entry) \
> +        --replace-quiet /opt/plasticscm5/client/linplasticx plasticgui \
> +        --replace-quiet /opt/plasticscm5/client/lingluonx gluon \
> +        --replace-quiet /opt/plasticscm5/theme/avalonia/icons/linunityvcs.ico linunityvcs \
> +        --replace-quiet /opt/plasticscm5/theme/avalonia/icons/lingluonx.ico lingluonx
> +    done

Ok, changed it to `--replace-fail`. `substitute` here is still used instead of `substituteInPlace` because we're not actually substituting files in-place, but copying them from the `*-unwrapped` package into the wrapped one.
