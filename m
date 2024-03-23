From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarkus: init at 3.8.3
Date: Sat, 23 Mar 2024 19:12:23 +0000
Message-ID: <298149.rc1536679137@nixpkgs.nixlore.dev>
In-Reply-To: <298149.patch.ee29fc964db5@nixpkgs.nixlore.dev>
References: <298149@nixpkgs.nixlore.dev> <298149.patch.ee29fc964db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298149#discussion_r1536679137
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quarkus/package.nix b/pkgs/by-name/qu/quarkus/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  launcher = writeScript "quarkus" ''
> +    #! ${bash}/bin/bash
> +
> +    export CLASSPATH=@LIB@/quarkus-cli-${finalAttrs.version}-runner.jar
> +    export JAVA_HOME="${openjdk}"
> +
> +    exec ${openjdk}/bin/java $JAVA_OPTS -classpath $CLASSPATH -Dapp.name="quarkus" -Dapp-pid="$$" -Dapp.repo="@LIB@" -Dapp.home="@OUT@" -Dbasedir="@OUT@" io.quarkus.cli.Main "$@"

```suggestion
    exec ${openjdk}/bin/java $JAVA_OPTS -classpath $CLASSPATH -Dapp.name="quarkus" -Dapp-pid="$$" -Dapp.repo="@out@/lib" -Dapp.home="@out@" -Dbasedir="@out@" io.quarkus.cli.Main "$@"
```
