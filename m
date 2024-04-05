From: "estka" <estka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka-cmak: init at 3.0.0.6
Date: Fri, 05 Apr 2024 10:30:33 +0000
Message-ID: <301475.rc1553357034@nixpkgs.nixlore.dev>
In-Reply-To: <301475.patch.060e03e117e2@nixpkgs.nixlore.dev>
References: <301475@nixpkgs.nixlore.dev> <301475.patch.060e03e117e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301475#discussion_r1553357034
X-GitHub-Login: estka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kafka-cmak/package.nix b/pkgs/by-name/ka/kafka-cmak/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv ./* $out
> +    wrapProgram $out/bin/cmak \
> +      --set JAVA_HOME ${jdk.home} \
> +      --prefix PATH : ${lib.makeBinPath [ gawk ]}
> +  '';
> +

```suggestion
passthru.updateScript = ./update.sh;
```
