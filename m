From: "ungeskriptet" <ungeskriptet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshwifty: init at 0.4.0-beta-release
Date: Sun, 17 Aug 2025 11:57:45 +0000
Message-ID: <419484.rc2280850451@nixpkgs.nixlore.dev>
In-Reply-To: <419484.rc2275875459@nixpkgs.nixlore.dev>
References: <419484@nixpkgs.nixlore.dev> <419484.rc2275875459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419484#discussion_r2280850451
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ldflags = [
> +    "-s -w -X github.com/nirui/sshwifty/application.version=${finalAttrs.version}"
> +  ];
> +
> +  postInstall = ''
> +    find $out/bin ! -name sshwifty -type f -exec rm -rf {} \;
> +  '';
> +

Thanks, applied.
I removed versionCheckProgramArg as sshwifty doesn't take any specific arguments and any argument will start the server.
