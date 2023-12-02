From: "mr360" <mr360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] devcontainers-cli: init at 0.54.1
Date: Sat, 02 Dec 2023 20:44:11 +0000
Message-ID: <271392.rc1412868888@nixpkgs.nixlore.dev>
In-Reply-To: <271392.rc1412847246@nixpkgs.nixlore.dev>
References: <271392@nixpkgs.nixlore.dev> <271392.rc1412847246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271392#discussion_r1412868888
X-GitHub-Login: mr360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/devcontainers-cli/default.nix b/pkgs/development/tools/devcontainers-cli/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://containers.dev";
> +    description = "A reference implementation for the specification that \
> +      can create and configure a dev container from a devcontainer.json";
> +    license = licenses.mit;
> +    platforms = lib.intersectLists (lib.platforms.linux) (lib.platforms.x86_64);

I like the former approach because it uses the lib.platforms prefix, thus easier to spot if a mistyped platform is used.
