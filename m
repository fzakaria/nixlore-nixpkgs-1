From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: init at 0.22.3
Date: Tue, 02 Apr 2024 17:32:53 +0000
Message-ID: <283305.rc1548294883@nixpkgs.nixlore.dev>
In-Reply-To: <283305.rc1548274865@nixpkgs.nixlore.dev>
References: <283305@nixpkgs.nixlore.dev> <283305.rc1548274865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283305#discussion_r1548294883
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    installPhase = ''
> +      runHook preInstall
> +
> +      find $GRADLE_USER_HOME/caches/modules-2 -type f -regex '.*\.\(jar\|pom\)' \
> +        | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
> +        | sh
> +      # weird dependency resolution fix
> +      ln -s $out/com/squareup/okio/okio-jvm/3.6.0/okio-jvm-3.6.0.jar $out/com/squareup/okio/okio/3.6.0/okio-3.6.0.jar

It's going to return an error if the dependencies change, so I can easily just change this version accordingly.
