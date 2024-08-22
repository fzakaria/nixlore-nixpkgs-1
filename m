From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `netlify-cli`: use buildNpmPackage
Date: Thu, 22 Aug 2024 13:26:03 +0000
Message-ID: <336530.rc1727057760@nixpkgs.nixlore.dev>
In-Reply-To: <336530.patch.4defdf58a033@nixpkgs.nixlore.dev>
References: <336530@nixpkgs.nixlore.dev> <336530.patch.4defdf58a033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336530#discussion_r1727057760
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
> @@ -1,18 +1,61 @@
> [...]
> +      runHook postInstall
> +    '';
> +  };
> +in buildNpmPackage rec {
> +  inherit pname version src;
> +
> +  postPatch = ''
> +    substituteInPlace package.json --replace 'is-ci ||' 'true ||'

```suggestion
    substituteInPlace package.json --replace-fail 'is-ci ||' 'true ||'
```
