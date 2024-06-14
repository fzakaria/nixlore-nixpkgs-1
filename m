From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Minor Nixpkgs doc improvements
Date: Fri, 14 Jun 2024 19:41:31 +0000
Message-ID: <319875.rc1640266880@nixpkgs.nixlore.dev>
In-Reply-To: <319875.rc1640223307@nixpkgs.nixlore.dev>
References: <319875@nixpkgs.nixlore.dev> <319875.rc1640223307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319875#discussion_r1640266880
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -99,20 +100,30 @@ in pkgs.stdenv.mkDerivation {
> [...]
> +        file.hasExt "md"
> +        || file.hasExt "md.in"
> +      ) ./.)
> +      ./style.css
> +      ./anchor-use.js
> +      ./anchor.min.js
> +      ./manpage-urls.json
> +    ];

Right, my thought is that it's expected in docs to have css, js, and json. Sort of the converse, where there's unexpected breakage due to needing to allowlist one sort of file (css, js) but not another (md).
