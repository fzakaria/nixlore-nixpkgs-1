From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 15 Sep 2024 23:07:20 +0000
Message-ID: <274052.rc1760381428@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1760381428
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -0,0 +1,100 @@
> [...]
> +      # copy built modules to package...
> +      echo "Copying built matrix-sdk-crypto-nodejs modules to package..."
> +      cp -a ${matrix-sdk-crypto-nodejs}/lib/node_modules/* node_modules/
> +      echo "Adding version.txt..."
> +      mkdir -p deps/draupnir/
> +      echo "${version}-nix" > deps/draupnir/version.txt
> +
> +      sed -i 's/corepack //g' deps/draupnir/package.json

(Copy paste from commit description)
fixup! draupnir: init at 2.0.0-beta.6 - ugly sed hack to drop corepack

Fixes build with corepack upstream introduced by https://github.com/the-draupnir-project/Draupnir/pull/472
Upstream may move to yarn v4, need to investigate options. (https://github.com/the-draupnir-project/Draupnir/issues/475)
Looks like the recommended option is to use a fixed-output derivation?
 
Sources:
- https://www.reddit.com/r/NixOS/comments/1f8tq94/its_2024_has_anyone_figured_out_how_to_build_a/
- https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/tilt/assets.nix

Any suggestions? I'm sure this is an ugly, unnecessary hack, but I couldn't find any documentation on the topic.
