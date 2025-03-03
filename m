From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.blink-cmp: remove old patch and use upstream bypass method
Date: Mon, 03 Mar 2025 07:46:13 +0000
Message-ID: <386511.rc1977016322@nixpkgs.nixlore.dev>
In-Reply-To: <386511.patch.d39e23d37c83@nixpkgs.nixlore.dev>
References: <386511@nixpkgs.nixlore.dev> <386511.patch.d39e23d37c83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386511#discussion_r1977016322
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
> @@ -41,10 +41,16 @@ vimUtils.buildVimPlugin {
> [...]
>      '';
>  
> +  # TODO: Remove this patch when updating to next version
>    patches = [
> -    (replaceVars ./force-version.patch { inherit (src) tag; })
> +    (fetchpatch {
> +      name = "blink-add-bypass-for-nix.patch";
> +      url = "https://github.com/Saghen/blink.cmp/commit/6c83ef1ae34abd7ef9a32bfcd9595ac77b61037c.patch";

For better reproducibility 
```suggestion
      url = "https://github.com/Saghen/blink.cmp/commit/6c83ef1ae34abd7ef9a32bfcd9595ac77b61037c.patch?full_index=1";
```
