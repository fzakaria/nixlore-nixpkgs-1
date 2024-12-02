From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fishPlugins: init multiple fish shell plugins
Date: Mon, 02 Dec 2024 19:44:39 +0000
Message-ID: <361183.rc1866514014@nixpkgs.nixlore.dev>
In-Reply-To: <361183.patch.dc2c4a939f00@nixpkgs.nixlore.dev>
References: <361183@nixpkgs.nixlore.dev> <361183.patch.dc2c4a939f00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361183#discussion_r1866514014
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/editor-updater.nix b/pkgs/shells/fish/plugins/editor-updater.nix
> @@ -0,0 +1,20 @@
> [...]
> +buildFishPlugin rec {
> +  pname = "editor-updater";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "dudeofawesome";
> +    repo = "fish-plugin-editor-updater";
> +    rev = "v${version}";

Prefixing with `refs/tags` avoids collisions with branches
```suggestion
    rev = "refs/tags/v${version}";
```
