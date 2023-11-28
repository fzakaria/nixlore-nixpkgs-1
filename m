From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devcontainer-cli: init at 0.53.0, nodePackages.node-pty: init at 1.0.0
Date: Tue, 28 Nov 2023 09:12:10 +0000
Message-ID: <267525.rc1407442596@nixpkgs.nixlore.dev>
In-Reply-To: <267525.rc1406885626@nixpkgs.nixlore.dev>
References: <267525@nixpkgs.nixlore.dev> <267525.rc1406885626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267525#discussion_r1407442596
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devcontainer-cli/package.nix b/pkgs/by-name/de/devcontainer-cli/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    yarn --offline --production install
> +
> +    rm -rf node_modules/node-pty
> +    ln -s ${nodePackages.node-pty}/lib/node_modules/node-pty node_modules/node-pty

As far as I can remember, it builds just fine but fails during runtime due to missing `../build/{Release,Debug}/pty.node`. The reason was that it's missing executables that were supposed to be built with node-gyp. These would've normally had been built with npm/yarn, but for some reason aren't done so properly when using `fetchYarnDeps`. That is the reason why I ended up packaging this package standalone as well.
