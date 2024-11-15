From: "BastianAsmussen" <BastianAsmussen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-init: init at v1.3.0
Date: Fri, 15 Nov 2024 16:20:35 +0000
Message-ID: <356191.rc1844128787@nixpkgs.nixlore.dev>
In-Reply-To: <356191.rc1844108378@nixpkgs.nixlore.dev>
References: <356191@nixpkgs.nixlore.dev> <356191.rc1844108378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356191#discussion_r1844128787
X-GitHub-Login: BastianAsmussen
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

I don't think so sadly. Docker Desktop does distribute an ARM version for Windows and also versions for Apple Silicon, but none for Linux, I'm afraid. We could try to hack it together by using the Windows or Apple versions and wrapping them perhaps? I'm not exactly sure if I'd call it good practice, though.
