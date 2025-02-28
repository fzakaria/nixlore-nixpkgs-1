From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets: modernize and disable failing test
Date: Fri, 28 Feb 2025 08:49:20 +0000
Message-ID: <385592.rc1975034595@nixpkgs.nixlore.dev>
In-Reply-To: <385592.patch.2b3b74c58e51@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev> <385592.patch.2b3b74c58e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592#discussion_r1975034595
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/alternatives.nix b/pkgs/tools/audio/beets/plugins/alternatives.nix
> @@ -43,5 +43,8 @@ python3Packages.buildPythonApplication rec {
>        lovesegfault
>      ];
>      license = lib.licenses.mit;
> +    # Tests fail on darwin with:
> +    # Exception: Unsupported system: Darwin
> +    platforms = lib.platforms.linux;

In version 0.13.1 this shouldn't fail. See:

https://github.com/geigerzaehler/beets-alternatives/compare/v0.13.0..v0.13.1#diff-4dd682d5c858fe7d3f39400e3da7a0ea9e77232bab93c6d51e5cb523844665b2L248
