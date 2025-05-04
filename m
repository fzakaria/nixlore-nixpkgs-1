From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plant-it: init at 0.10.0
Date: Sun, 04 May 2025 18:19:51 +0000
Message-ID: <404158.rc2072677271@nixpkgs.nixlore.dev>
In-Reply-To: <404158.patch.e2b421c16910@nixpkgs.nixlore.dev>
References: <404158@nixpkgs.nixlore.dev> <404158.patch.e2b421c16910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404158#discussion_r2072677271
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plant-it/package.nix b/pkgs/by-name/pl/plant-it/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +maven.buildMavenPackage rec {
> +  pname = "plant-it";
> +  inherit version;
> +  src = backend-src;
> +
> +  mvnHash = "sha256-3YQOZMXMI6BrHkqud2OKColJWbDXfwnAwRifYxbleqI=";
> +  nativeBuildInputs = [
> +    makeWrapper

```suggestion
    makeBinaryWrapper
```
You probably want `makeBinaryWrapper`, as it's the [preferred implementation](https://nixos.org/manual/nixpkgs/unstable/#fun-makeWrapper) of `makeWrapper`.
