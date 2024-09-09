From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.avante-nvim: Init at 2024-09-15
Date: Mon, 09 Sep 2024 06:21:23 +0000
Message-ID: <339921.rc1749629349@nixpkgs.nixlore.dev>
In-Reply-To: <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
References: <339921@nixpkgs.nixlore.dev> <339921.patch.2f227e4ff5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339921#discussion_r1749629349
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -152,6 +152,18 @@
>      dependencies = with super; [ plenary-nvim ];
>    };
>  
> +  avante-nvim = (callPackage ./avante-nvim { }).overrideAttrs {

```suggestion
  avante-nvim = (callPackage ./avante-nvim { inherit (darwin.apple_sdk.frameworks) Security; }).overrideAttrs {
```
