From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmw: disable asan and ubsan from subproject, add `gettext` for Darwin
Date: Thu, 08 May 2025 20:58:36 +0000
Message-ID: <404929.rc2080457300@nixpkgs.nixlore.dev>
In-Reply-To: <404929.patch.b748223eacba@nixpkgs.nixlore.dev>
References: <404929@nixpkgs.nixlore.dev> <404929.patch.b748223eacba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404929#discussion_r2080457300
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmw/package.nix b/pkgs/by-name/rm/rmw/package.nix
> @@ -30,6 +30,11 @@ stdenv.mkDerivation rec {
>      ncurses
>    ];

```suggestion
  ] ++ lib.optional stdenv.hostPlatform.isDarwin gettext;
```

allows it to build on macos.
