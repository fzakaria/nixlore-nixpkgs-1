From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dokieli: 0-unstable-2024-09-23 -> 0-unstable-2024-12-12
Date: Fri, 04 Apr 2025 07:14:33 +0000
Message-ID: <395804.rc2028247876@nixpkgs.nixlore.dev>
In-Reply-To: <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
References: <395804@nixpkgs.nixlore.dev> <395804.patch.08c74d53e482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395804#discussion_r2028247876
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -52,7 +53,12 @@ mkYarnPackage rec {
> [...]
>      platforms = lib.platforms.all;
> -    maintainers = with lib.maintainers; [ shogo ];
> +    maintainers =
> +      with lib.maintainers;
> +      [
> +        shogo
> +      ]
> +      ++ lib.teams.ngi.members;

No need to make the diff bigger than what it needs to be:

```suggestion
    maintainers = with lib.maintainers; [ shogo ] ++ lib.teams.ngi.members;
```
