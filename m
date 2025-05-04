From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oakctl: init at 0.2.12
Date: Sun, 04 May 2025 07:01:31 +0000
Message-ID: <403889.rc2072537633@nixpkgs.nixlore.dev>
In-Reply-To: <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
References: <403889@nixpkgs.nixlore.dev> <403889.patch.6dd743e44f45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403889#discussion_r2072537633
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oakctl/package.nix b/pkgs/by-name/oa/oakctl/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = [ "version" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    install -m 0755 $src $out/bin/oakctl

```suggestion
    install -D -m 0755 $src $out/bin/oakctl
```
