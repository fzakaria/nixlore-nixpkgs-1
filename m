From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions.reditorsupport.r: init 2.8.2
Date: Wed, 01 May 2024 17:27:52 +0000
Message-ID: <308311.rc1586540464@nixpkgs.nixlore.dev>
In-Reply-To: <308311.patch.b40da1f02add@nixpkgs.nixlore.dev>
References: <308311@nixpkgs.nixlore.dev> <308311.patch.b40da1f02add@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308311#discussion_r1586540464
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  postInstall = ''
> +    cd "$out/$installPrefix"
> +    jq '.contributes.configuration.properties."r.rpath.mac".default = "${lib.getExe' R "R"}"' package.json | sponge package.json
> +    jq '.contributes.configuration.properties."r.rpath.linux".default = "${lib.getExe' R "R"}"' package.json | sponge package.json
> +    jq '.contributes.configuration.properties."r.rterm.mac".default = "${lib.getExe python311Packages.radian}"' package.json | sponge package.json
> +    jq '.contributes.configuration.properties."r.rterm.linux".default = "${lib.getExe python311Packages.radian}"' package.json | sponge package.json
> +  '';
> +  meta = {

```suggestion
  meta = {
    changelog = "https://marketplace.visualstudio.com/items/REditorSupport.r/changelog";
```
