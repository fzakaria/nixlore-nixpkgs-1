From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 16 Dec 2023 00:22:38 +0000
Message-ID: <272380.rc1428606274@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1428606274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -0,0 +1,137 @@
> [...]
> +
> +```nix
> +passthru.updateDeps = gradle.updateDeps { inherit pname; };
> +```
> +
> +Then, build the update script via `nix-build -A <pname>.updateDeps` and
> +run it via `./result`. It will generate `deps.json` in your package
> +directory. You can then import it:

```suggestion
Then run the update script like `$(nix-build -A <pname>.updateDeps).
It will generate `deps.json` in your package directory. You can then import it:
```
