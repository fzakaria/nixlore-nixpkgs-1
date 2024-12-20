From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins: update on 2024-12-20
Date: Fri, 20 Dec 2024 08:27:32 +0000
Message-ID: <366698.rc1893624462@nixpkgs.nixlore.dev>
In-Reply-To: <366698.patch.48d7517fc95d@nixpkgs.nixlore.dev>
References: <366698@nixpkgs.nixlore.dev> <366698.patch.48d7517fc95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366698#discussion_r1893624462
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/sg-nvim/default.nix b/pkgs/applications/editors/vim/plugins/sg-nvim/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +let
> +  version = "1.1.0-unstable-2024-12-15";
> +  src = fetchFromGitHub {
> +    owner = "sourcegraph";
> +    repo = "sg.nvim";
> +    rev = "7c423ebeb028b3534eb20fe54972825384dbe7d6";
> +    sha256 = "1d9ag1q9yxiai5hfm0x4am710gqzx3liw4qg10glskjczmgiic00";

```suggestion
    hash = "sha256-ALAYX/1MTk0fCA8THunoHz8QTlWkg+pgiSp2n3B4KrU=";
```

`nix-update` doesn't know how to properly handle `sha256 = ...` and updates it to

```nix
sha256 = "sha256-ALAYX/1MTk0fCA8THunoHz8QTlWkg+pgiSp2n3B4KrU=";
```

Though this works fine
