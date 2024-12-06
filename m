From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] slimevr, slimevr-server: init at 0.13.2
Date: Fri, 06 Dec 2024 09:51:11 +0000
Message-ID: <356873.rc1872955759@nixpkgs.nixlore.dev>
In-Reply-To: <356873.patch.4b80c986dc33@nixpkgs.nixlore.dev>
References: <356873@nixpkgs.nixlore.dev> <356873.patch.4b80c986dc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356873#discussion_r1872955759
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    '';
> +
> +  # solarxr needs to be installed after compiling its Typescript files. This isn't
> +  # done the first time, because `pnpm_9.configHook` ignores `package.json` scripts.
> +  preBuild = ''
> +    pnpm --filter solarxr-protocol install
> +  '';
> +

```suggestion

  doCheck = false; # no tests

```
Otherwise the test configuration takes quite some time to compile.
