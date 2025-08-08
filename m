From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] defold-bob: init at 1.10.1
Date: Fri, 08 Aug 2025 06:15:54 +0000
Message-ID: <408995.rc2262029830@nixpkgs.nixlore.dev>
In-Reply-To: <408995.patch.e7fe6da18dae@nixpkgs.nixlore.dev>
References: <408995@nixpkgs.nixlore.dev> <408995.patch.e7fe6da18dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408995#discussion_r2262029830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/defold-bob/package.nix b/pkgs/by-name/de/defold-bob/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -m 444 -D $src $out/bob.jar
> +    makeWrapper ${jdk21}/bin/java $out/bin/defold-bob \
> +      --add-flags "-jar $out/bob.jar"
> +    runHook postInstall
> +  '';
> +

```suggestion

  doInstallCheck = true;
  nativeInstallCheckInputs = [ versionCheckHook ];

```
