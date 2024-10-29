From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] public-transport-enabler: init at 20231217
Date: Tue, 29 Oct 2024 12:47:13 +0000
Message-ID: <285566.rc1820729122@nixpkgs.nixlore.dev>
In-Reply-To: <285566.patch.6c57541d8836@nixpkgs.nixlore.dev>
References: <285566@nixpkgs.nixlore.dev> <285566.patch.6c57541d8836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285566#discussion_r1820729122
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/public-transport-enabler/package.nix b/pkgs/by-name/pu/public-transport-enabler/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    '';
> +
> +    # perl code mavenizes pathes (com.squareup.okio/okio/1.13.0/a9283170b7305c8d92d25aff02a6ab7e45d06cbe/okio-1.13.0.jar -> com/squareup/okio/okio/1.13.0/okio-1.13.0.jar)
> +    installPhase = ''
> +      find $GRADLE_USER_HOME/caches/modules-2 -type f -regex '.*\.\(jar\|pom\)' \
> +        | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
> +        | sh
> +    '';

I think there is a better way to package these using `mitmCache`.
