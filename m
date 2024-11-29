From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nifty8: init at 8.5.2
Date: Fri, 29 Nov 2024 07:51:43 +0000
Message-ID: <331151.rc1863091846@nixpkgs.nixlore.dev>
In-Reply-To: <331151.patch.211edf1c0770@nixpkgs.nixlore.dev>
References: <331151@nixpkgs.nixlore.dev> <331151.patch.211edf1c0770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331151#discussion_r1863091846
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    python3 -m pytest test
> +
> +    if [ "${stdenv.hostPlatform.system}" != "aarch64-linux" ] && \
> +       [ "${stdenv.hostPlatform.system}" != "x86_64-darwin" ]; then

```suggestion
    if [ "${stdenv.buildPlatform.system}" != "aarch64-linux" ] && \
       [ "${stdenv.buildPlatform.system}" != "x86_64-darwin" ]; then
```
Though it doesn't really matter since tests are only run for build == host anyway.
