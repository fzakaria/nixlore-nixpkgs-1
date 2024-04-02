From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: init at 0.22.3
Date: Tue, 02 Apr 2024 17:10:26 +0000
Message-ID: <283305.rc1548265975@nixpkgs.nixlore.dev>
In-Reply-To: <283305.patch.86258a598932@nixpkgs.nixlore.dev>
References: <283305@nixpkgs.nixlore.dev> <283305.patch.86258a598932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283305#discussion_r1548265975
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stirling-pdf/package.nix b/pkgs/by-name/st/stirling-pdf/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +
> +    # perl code mavenizes pathes (com.squareup.okio/okio/1.13.0/a9283170b7305c8d92d25aff02a6ab7e45d06cbe/okio-1.13.0.jar -> com/squareup/okio/okio/1.13.0/okio-1.13.0.jar)
> +    installPhase = ''
> +      runHook preInstall
> +
> +      find $GRADLE_USER_HOME/caches/modules-2 -type f -regex '.*\.\(jar\|pom\)' \
> +        | perl -pe 's#(.*/([^/]+)/([^/]+)/([^/]+)/[0-9a-f]{30,40}/([^/\s]+))$# ($x = $2) =~ tr|\.|/|; "install -Dm444 $1 \$out/$x/$3/$4/$5" #e' \
> +        | sh

Does it make sense to pipe potentially bad input relatively blindly into sh? I understand the input needs to be output of the regex as well as needs matching input to be generated from the gradle tasks; I still feel like a construct using xargs on install would be safer.
