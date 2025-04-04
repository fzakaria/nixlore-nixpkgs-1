From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2024-09-23 -> 0-unstable-2024-12-12
Date: Fri, 04 Apr 2025 14:24:53 +0000
Message-ID: <395804.rc2028912977@nixpkgs.nixlore.dev>
In-Reply-To: <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
References: <395804@nixpkgs.nixlore.dev> <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395804#discussion_r2028912977
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -1,37 +1,46 @@
> [...]
> +    hash = "sha256-CzSyQVyeJVOP8NCsa7ST3atG87V1KPSBzTRi0brMFYw=";
>    };
>  
>    offlineCache = fetchYarnDeps {
> -    yarnLock = src + "/yarn.lock";
> -    hash = "sha256-TEXCCLFhpwHZJ8zRGsC7J6EwNaFpIi+CZ3L5uilebK4=";
> +    yarnLock = "${finalAttrs.src}/yarn.lock";
> +    hash = "sha256-bw5HszcHZ60qgYgm4qfhZEYXjJAQ2DXhWU0Reqb9VpQ=";

Try setting the hash to this:

```suggestion
    hash =
      if stdenv.hostPlatform.isDarwin then
        "sha256-bw5HszcHZ60qgYgm4qfhZEYXjJAQ2DXhWU0Reqb9VpQ="
      else
        "sha256-rwHBDBWZe4cdTyL7lNkB4nlpd5MWzbTU6kzdLBWcq0M=";
```
