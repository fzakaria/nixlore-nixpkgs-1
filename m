From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 06 Nov 2023 18:11:34 +0000
Message-ID: <265783.rc1383763233@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1715876795@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1715876795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1383763233
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-directory-connector/package.nix b/pkgs/by-name/bi/bitwarden-directory-connector/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    makeCacheWritable = true;
> +    npmBuildScript = "build:cli:prod";
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -R {build-cli,node_modules} $out
> +    '';

```suggestion
    installPhase = ''
      runHook preInstall
      mkdir -p $out
      cp -R {build-cli,node_modules} $out
      runHook postInstall
    '';
```
