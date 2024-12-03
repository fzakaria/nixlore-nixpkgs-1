From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Tue, 03 Dec 2024 08:46:09 +0000
Message-ID: <358078.rc1867277837@nixpkgs.nixlore.dev>
In-Reply-To: <358078.patch.a70b0958b948@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev> <358078.patch.a70b0958b948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#discussion_r1867277837
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/blink-cmp/default.nix
> @@ -32,6 +35,16 @@ vimUtils.buildVimPlugin {
>      mkdir -p target/release
>      ln -s ${blink-fuzzy-lib}/lib/libblink_cmp_fuzzy.${libExt} target/release/libblink_cmp_fuzzy.${libExt}
>    '';
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "vimPlugins.blink-cmp.blink-fuzzy-lib";
> +    };

I believe it's unnecessary to specify the `attrPath` as I was able to successfully update without it:

```suggestion
    updateScript = nix-update-script { };
```
