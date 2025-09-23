From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Tue, 23 Sep 2025 20:52:35 +0000
Message-ID: <395534.rc2373423900@nixpkgs.nixlore.dev>
In-Reply-To: <395534.patch.516785e5eeee@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev> <395534.patch.516785e5eeee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#discussion_r2373423900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unofficial-homestuck-collection/package.nix b/pkgs/by-name/un/unofficial-homestuck-collection/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +    # setup yarn
> +    fixup-yarn-lock yarn.lock
> +    yarn config --offline set ignore-engines true
> +    yarn config --offline set yarn-offline-mirror $offlineCache
> +    yarn install --offline --frozen-lockfile --ignore-scripts --no-progress
> +    patchShebangs node_modules
> +
> +    # fixup node_modules

Are those dead symlinks? Then maybe just rm them?
