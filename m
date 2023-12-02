From: "mr360" <mr360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] devcontainers-cli: init at 0.54.1
Date: Sat, 02 Dec 2023 20:53:38 +0000
Message-ID: <271392.rc1412872089@nixpkgs.nixlore.dev>
In-Reply-To: <271392.rc1412847341@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev> <271392.rc1412847341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392#discussion_r1412872089
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  inherit pname version;
> +
> +  src = fetchzip {
> +    inherit hash;
> +    url = "https://registry.npmjs.org/@devcontainers/cli/-/cli-${version}.tgz";
> +  };

In my opinion, this approach is far easier to maintain and works well. This is the same as doing a `npm install -g @devcontainers-cli`. There is no further compilation that is needed -- we fetch, extract and move to the $out folder.
