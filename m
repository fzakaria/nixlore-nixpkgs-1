From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 1.9.3 -> 1.46.0, repackage with pnpm.fetchDeps
Date: Tue, 18 Jun 2024 13:27:37 +0000
Message-ID: <319310.rc1644468739@nixpkgs.nixlore.dev>
In-Reply-To: <319310.patch.a0b3e63b7d8c@nixpkgs.nixlore.dev>
References: <319310@nixpkgs.nixlore.dev> <319310.patch.a0b3e63b7d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319310#discussion_r1644468739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/{lib,bin}
> +    cp -r {packages,node_modules} $out/lib
> +    ln -s $out/lib/packages/cli/bin/n8n $out/bin/n8n
> +
> +    wrapProgram $out/bin/n8n \
> +      --set N8N_RELEASE_TYPE "stable"

```suggestion
    makeWrapper $out/lib/packages/cli/bin/n8n $out/bin/n8n \
      --set N8N_RELEASE_TYPE "stable"
```
