From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-init: init at v1.3.0
Date: Fri, 15 Nov 2024 16:04:01 +0000
Message-ID: <356191.rc1844108378@nixpkgs.nixlore.dev>
In-Reply-To: <356191.patch.8acdab9b3579@nixpkgs.nixlore.dev>
References: <356191@nixpkgs.nixlore.dev> <356191.patch.8acdab9b3579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356191#discussion_r1844108378
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-init/package.nix b/pkgs/by-name/do/docker-init/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Creates Docker-related starter files for your project";
> +    homepage = "https://docs.docker.com/reference/cli/docker/init";
> +    downloadPage = "https://docs.docker.com/desktop/release-notes/#4320";
> +    mainProgram = "docker-init";
> +    license = licenses.unfree;
> +    platforms = [ "x86_64-linux" ];

Could this work on arm linux as well? You could check `stdenv.hostPlatform.isAarch64` and set the `src` appropriately
