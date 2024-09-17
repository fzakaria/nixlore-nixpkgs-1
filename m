From: "noamsto" <noamsto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aicommit2: init at 2.1.5
Date: Tue, 17 Sep 2024 19:17:13 +0000
Message-ID: <329349.rc1763778331@nixpkgs.nixlore.dev>
In-Reply-To: <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
References: <329349@nixpkgs.nixlore.dev> <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329349#discussion_r1763778331
X-GitHub-Login: noamsto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aicommit2/package.nix b/pkgs/by-name/ai/aicommit2/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  preFixup = ''
> +    makeWrapper ${lib.getExe nodejs} $out/bin/aicommit2 \
> +    --chdir "$out/lib/aicommit2" \
> +    --append-flags "$out/lib/aicommit2/dist/cli.mjs"
> +  '';

This change is required as well!

```suggestion
  preFixup = ''
    patchShebangs $out/lib/aicommit2/dist/cli.mjs
    ln -s $out/lib/aicommit2/dist/cli.mjs $out/bin/aicommit2
    ln -s $out/lib/aicommit2/dist/cli.mjs $out/bin/aic2
  '';
```
