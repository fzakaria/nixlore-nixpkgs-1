From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Sun, 03 Nov 2024 23:58:02 +0000
Message-ID: <326102.rc1827097429@nixpkgs.nixlore.dev>
In-Reply-To: <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1827097429
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    runHook preInstall
> +
> +    export CUSTOM_LIBS=$out/share/java
> +    export JAR=$CUSTOM_LIBS/filius.jar
> +
> +    # "install -D" creates missing folders
> +    install -D filius.jar $JAR
> +    cp -r . $CUSTOM_LIBS/

Nitpick: Some things appear to be vendored that we have packaged in Nixpkgs (`batik`, `xmlgraphics`, and some of the `commons` packages come to mind). Could you change the script to replace them with symlinks to the Nixpkgs-packaged JARs?
