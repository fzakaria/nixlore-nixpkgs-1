From: "Guanran928" <Guanran928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv-osc-modern, modernx, modernx-zydezu: init
Date: Thu, 21 Mar 2024 09:45:20 +0000
Message-ID: <296835.rc1533533071@nixpkgs.nixlore.dev>
In-Reply-To: <296835.rc1533435539@nixpkgs.nixlore.dev>
References: <296835@nixpkgs.nixlore.dev> <296835.rc1533435539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296835#discussion_r1533533071
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/wrapper.nix b/pkgs/applications/video/mpv/wrapper.nix
> @@ -33,6 +34,9 @@ let
>      ] ++ lib.optionals mpv.vapoursynthSupport [
>        mpv.vapoursynth.python3
>      ]);
> +
> +    availableFontPaths = map (x: "${x}/share/fonts") (builtins.filter (n: builtins.pathExists "${n}/share/fonts") scripts);

Should I revert to the old approach? But I don't think the old approach would work if multiple scripts needs custom fonts

For example:
Script A needs font `Foo`
Script B needs font `Bar`

And the $FONTCONFIG_FILE in the wrapper will be overwritten and only uses the final one:
```
......
export FONTCONFIG_FILE='/nix/store/x6fmb61dzkj2gpfphmv34pjk7mxpvkvr-fonts.conf'
export FONTCONFIG_FILE='/nix/store/mpivg0scwgjkjy4pxrwyz4vsblccsxbh-fonts.conf'
```
