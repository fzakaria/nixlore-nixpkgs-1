From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Mon, 02 Feb 2026 09:30:16 +0000
Message-ID: <376299.rc2753388353@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2751745200@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2751745200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2753388353
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bun/hooks/default.nix b/pkgs/by-name/bu/bun/hooks/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +              ${preInstall}
> +
> +              bun install \
> +                  --force \
> +                  ${lib.escapeShellArgs (lib.map (package: "--filter=${package}") workspaces)} \
> +                  ${lib.escapeShellArgs installFlags} \
> +                  --frozen-lockfile

After more investigating, thanks to @kuflierl response, it seems that the two bytes you pointed that differs muse be the time the manifest was downloaded, which is require to enable `--minimum-release-age` policy.

Sooo `faketime` should be used, but I don't know how because of the (npmjs.org) cert checks...

I ran `rm -rf /tmp/tmp.3vqGQJK8jG/*; git clean -dfx; bun install --ignore-scripts --frozen-lockfile; cp /tmp/tmp.3vqGQJK8jG/*.npm /tmp/tmp.HPtRg8zrAI; rm -rf /tmp/tmp.3vqGQJK8jG/*; git clean -dfx; bun install --ignore-scripts --frozen-lockfile; hexdiff /tmp/tmp.3vqGQJK8jG/901e0ba8a925cc1b.npm /tmp/tmp.HPtRg8zrAI/901e0ba8a925cc1b.npm` in [VERT repo](https://github.com/VERT-sh/VERT), and the diff between the first byte and the other was 3, which seemed to the time `bun` take to install packages. (I also did the test with `sleep 5` and it gave me at diff of 8)
