From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabbitmq-java-client: drop
Date: Sat, 22 Mar 2025 21:04:18 +0000
Message-ID: <391100.rc2008918730@nixpkgs.nixlore.dev>
In-Reply-To: <391100.patch.132b7096ae66@nixpkgs.nixlore.dev>
References: <391100@nixpkgs.nixlore.dev> <391100.patch.132b7096ae66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391100#discussion_r2008918730
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rabbitmq-java-client/default.nix b/pkgs/development/libraries/rabbitmq-java-client/default.nix
> @@ -1,52 +1,67 @@
> [...]
> -  jre,
> -  python2,
> -  makeWrapper,
> +  maven,
> +  fetchFromGitHub,
> +  linkFarm,
> +  python3,
> +  ...

You should be able to remove the entry from `pkgs/top-level/all-packages.nix` (https://github.com/NixOS/nixpkgs/blob/6fe4a66c78e3eb7d6fe13fe8d205ea4ff17dce55/pkgs/top-level/all-packages.nix#L10241-L10244) and move this to `pkgs/by-name/ra/rabbitmq-java-client`, making this ellipsis unnecessary.
```suggestion

```
