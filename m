From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] cargo-tauri.hook: init
Date: Wed, 25 Sep 2024 18:44:51 +0000
Message-ID: <335751.rc1775779479@nixpkgs.nixlore.dev>
In-Reply-To: <335751.rc1742366188@nixpkgs.nixlore.dev>
References: <335751@nixpkgs.nixlore.dev> <335751.rc1742366188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335751#discussion_r1775779479
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-tauri/hook.nix b/pkgs/by-name/ca/cargo-tauri/hook.nix
> @@ -0,0 +1,55 @@
> [...]
> +    installScript =
> +      {
> +        darwin = ''
> +          mv "$tmpDir"/bundle/macos $out/Applications
> +        '';
> +
> +        linux = ''
> +          mv "$tmpDir"/bundle/deb/*/data/usr $out

Now I think about it again: a better option would be to use `jq` on `tauri.conf`. We should reliably be able to find that file based on the current build directory (`buildAndTestSubdir`)
