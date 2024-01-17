From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Fix chown in fakeRootCommands
Date: Wed, 17 Jan 2024 12:43:29 +0000
Message-ID: <281520.rc1455468536@nixpkgs.nixlore.dev>
In-Reply-To: <281520.rc1455429063@nixpkgs.nixlore.dev>
References: <281520@nixpkgs.nixlore.dev> <281520.rc1455429063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281520#discussion_r1455468536
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -46,6 +46,18 @@ let
> [...]
> +      name = "chown-test";
> +      tag = "latest";
> +      enableFakechroot = true;
> +      fakeRootCommands = ''
> +        touch testfile
> +        chown 12345:12345 testfile
> +      '';
> +      config.Entrypoint = [ "${pkgs.coreutils}/bin/stat" "-c" "%u:%g" "/testfile" ];

Applied, thank you
