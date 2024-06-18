From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: 1.9.3 -> 1.46.0, repackage with pnpm.fetchDeps
Date: Tue, 18 Jun 2024 13:28:30 +0000
Message-ID: <319310.rc1644470117@nixpkgs.nixlore.dev>
In-Reply-To: <319310.patch.a0b3e63b7d8c@nixpkgs.nixlore.dev>
References: <319310@nixpkgs.nixlore.dev> <319310.patch.a0b3e63b7d8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319310#discussion_r1644470117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +  # this can be removed when pnpm in nixpkgs is new enough for n8n
> +  patchPhase = ''
> +    runHook prePatch
> +
> +    jq '.packageManager = "pnpm@${pnpm.version}"' package.json | sponge package.json
> +
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = ''
    jq '.packageManager = "pnpm@${pnpm.version}"' package.json | sponge package.json
  '';
```
