From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] java: add {jre21, jre17, jre11}
Date: Fri, 04 Jul 2025 17:04:33 +0000
Message-ID: <422184.rc2185798162@nixpkgs.nixlore.dev>
In-Reply-To: <422184.rc2184643204@nixpkgs.nixlore.dev>
References: <422184@nixpkgs.nixlore.dev> <422184.rc2184643204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422184#discussion_r2185798162
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5632,17 +5632,59 @@ with pkgs;
> [...]
> +      "jdk.charsets"
> +      "jdk.localedata"
> +      "jdk.crypto.ec"
> +      "jdk.crypto.cryptoki"
> +      "jdk.security.auth"
> +      "jdk.unsupported"
> +      "jdk.zipfs"
> +    ];

The idea is to use something that doesn’t move.
In this context, java.se is useful because it allows you to avoid having complicated maintenance for adding jre.
The minimum number of stable modules have been added. They manage themselves.
Java has one advantage: it changes very little, at least not at the core level.
java.se is a bit like a meta module that calls a core.
JRE it has been added to properly support apps and to avoid the hassle of missing an important module or having to manage a long list of modules...
