From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devhub: init at 0.120.0
Date: Sun, 07 Jul 2024 15:16:03 +0000
Message-ID: <324499.rc1667714050@nixpkgs.nixlore.dev>
In-Reply-To: <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
References: <324499@nixpkgs.nixlore.dev> <324499.patch.9ae5c4310534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324499#discussion_r1667714050
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devhub/package.nix b/pkgs/by-name/de/devhub/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  stdenv.mkDerivation
> +  {
> +    inherit pname version src meta;
> +    nativeBuildInputs = [ undmg ];
> +    installPhase = ''
> +      runHook preInstall
> +      mkdir -p "$out/Applications"
> +      mv DevHub.app $out/Applications/

```suggestion
      install -D DevHub.app -t "$out/Applications"
```
