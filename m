From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk-chat: init at 0.2.3
Date: Sat, 17 Feb 2024 01:15:41 +0000
Message-ID: <286873.rc1493115311@nixpkgs.nixlore.dev>
In-Reply-To: <286873.patch.cfed7566fadf@nixpkgs.nixlore.dev>
References: <286873@nixpkgs.nixlore.dev> <286873.patch.cfed7566fadf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286873#discussion_r1493115311
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/squawk-chat/package.nix b/pkgs/by-name/sq/squawk-chat/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    url = "https://git.macaw.me/blue/squawk";
> +    rev = "fb843a13463e6600f86d9dde5aa728cdcfa57259";
> +    hash = "sha256-dPeB2DOJ22shgeV6UBXb6Kcswre4q3CRaWogLsLyl2U=";
> +  }).overrideAttrs (_: {
> +    GIT_CONFIG_COUNT = 1;
> +    GIT_CONFIG_KEY_0 = "url.https://git.macaw.me/.insteadOf";
> +    GIT_CONFIG_VALUE_0 = "gitea@git.macaw.me:";
> +  });

Maybe can you use `fetchFromGitea` ?
```
src = fetchFromGitea {
    domain = "git.macaw.me/";
    owner = "blue";
    repo = "squawk";
    rev = "v${version}";
    sha256 = "";
  };
  ```
Please use a tag reference whenever possible. If you want to use a specific commit, change the version to follow the conventions.
