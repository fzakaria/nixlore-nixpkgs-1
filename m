From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetch{gitlab,gitiles}: add tag argument
Date: Mon, 23 Dec 2024 21:01:38 +0000
Message-ID: <367322.rc1896119819@nixpkgs.nixlore.dev>
In-Reply-To: <367322.patch.e64344cb7e53@nixpkgs.nixlore.dev>
References: <367322@nixpkgs.nixlore.dev> <367322.patch.e64344cb7e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367322#discussion_r1896119819
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitiles/default.nix b/pkgs/build-support/fetchgitiles/default.nix
> @@ -3,24 +3,30 @@
> [...]
> +    rev ? null,
> +    tag ? null,
>      name ? "source",
>      ...
>    }@args:
>  
> +  let
> +    realrev = (if tag != null then "refs/tags/" + tag else rev);

Please do the same assert as `fetchFromGitLab`.
