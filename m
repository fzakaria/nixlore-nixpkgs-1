From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filius: init at 2.6.1
Date: Sun, 11 Aug 2024 11:32:19 +0000
Message-ID: <326102.rc1712966914@nixpkgs.nixlore.dev>
In-Reply-To: <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
References: <326102@nixpkgs.nixlore.dev> <326102.patch.70886e2f52c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326102#discussion_r1712966914
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/filius/package.nix b/pkgs/by-name/fi/filius/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +    export JAR=$CUSTOM_LIBS/filius.jar
> +
> +    # "install -D" creates missing folders
> +    install -D filius.jar $JAR
> +    cp -r . $CUSTOM_LIBS/
> +
> +    makeWrapper ${jre}/bin/java $out/bin/filius \
> +      --add-flags "-Duser.dir=$CUSTOM_LIBS/" \

```suggestion
      --prefix GTK_THEME : "Adwaita:light" \
      --add-flags "-Duser.dir=$CUSTOM_LIBS/" \
```
