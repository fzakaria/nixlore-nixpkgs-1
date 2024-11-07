From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: make node-based built-in LSPs work on NixOS
Date: Thu, 07 Nov 2024 19:30:43 +0000
Message-ID: <354063.rc1833240805@nixpkgs.nixlore.dev>
In-Reply-To: <354063.rc1832211275@nixpkgs.nixlore.dev>
References: <354063@nixpkgs.nixlore.dev> <354063.rc1832211275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354063#discussion_r1833240805
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
> @@ -34,6 +34,8 @@
>    git,
>    apple-sdk_15,
>    darwinMinVersionHook,
> +  makeWrapper,
> +  nodejs_23,

No, the Zed code only checks that the major version is >18. I'm not exactly familiar with node packaging so I just grabbed the first result of the package search. I'll change it to `nodePackages_latest.nodejs`.
