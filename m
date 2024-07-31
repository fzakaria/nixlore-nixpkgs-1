From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aicommit2: init at 2.1.5
Date: Wed, 31 Jul 2024 09:55:12 +0000
Message-ID: <329349.rc1698241158@nixpkgs.nixlore.dev>
In-Reply-To: <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
References: <329349@nixpkgs.nixlore.dev> <329349.patch.8a68ecb19620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329349#discussion_r1698241158
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aicommit2/package.nix b/pkgs/by-name/ai/aicommit2/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  '';
> +  preFixup = ''
> +    makeWrapper ${lib.getExe nodejs} $out/bin/aicommit2 \
> +    --chdir "$out/lib/aicommit2" \
> +    --append-flags "$out/lib/aicommit2/dist/cli.mjs"
> +
> +  '';
> +  meta = {

```suggestion
  '';

  preFixup = ''
    makeWrapper ${lib.getExe nodejs} $out/bin/aicommit2 \
      --chdir "$out/lib/aicommit2" \
      --append-flags "$out/lib/aicommit2/dist/cli.mjs"
  '';

  meta = {
```
