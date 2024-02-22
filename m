From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripgrep-all: add missing dependency - fzf
Date: Thu, 22 Feb 2024 18:58:26 +0000
Message-ID: <290220.rc1499755257@nixpkgs.nixlore.dev>
In-Reply-To: <290220.patch.21e27095c889@nixpkgs.nixlore.dev>
References: <290220@nixpkgs.nixlore.dev> <290220.patch.21e27095c889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290220#discussion_r1499755257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ripgrep-all/default.nix b/pkgs/tools/text/ripgrep-all/default.nix
> @@ -45,6 +47,10 @@ in rustPlatform.buildRustPackage rec {
>    postInstall = ''
>      wrapProgram $out/bin/rga \
>        --prefix PATH ":" "${lib.makeBinPath path}"
> +    wrapProgram $out/bin/rga-fzf \
> +      --prefix PATH ":" "${lib.makeBinPath path}"
> +    wrapProgram $out/bin/rga-fzf-open \
> +      --prefix PATH ":" "${lib.makeBinPath path}"

```suggestion
    for bin in $out/bin/; do
      wrapProgram $bin \
        --prefix PATH ":" "${lib.makeBinPath path}"
     done
```
