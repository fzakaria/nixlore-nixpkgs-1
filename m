From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetch{gitlab,gitiles}: add tag argument
Date: Tue, 24 Dec 2024 11:25:20 +0000
Message-ID: <367322.rc1896668357@nixpkgs.nixlore.dev>
In-Reply-To: <367322.rc1896119819@nixpkgs.nixlore.dev>
References: <367322@nixpkgs.nixlore.dev> <367322.rc1896119819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367322#discussion_r1896668357
X-GitHub-Login: Bot-wxt1221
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

@philiptaron Done.
