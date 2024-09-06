From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forgejo: refactor to ease overriding
Date: Fri, 06 Sep 2024 12:17:57 +0000
Message-ID: <340059.rc1747029311@nixpkgs.nixlore.dev>
In-Reply-To: <340059.rc1746986833@nixpkgs.nixlore.dev>
References: <340059@nixpkgs.nixlore.dev> <340059.rc1746986833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340059#discussion_r1747029311
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
> @@ -1,9 +1,12 @@
>  {
>    lts ? false,
>    version,
> +  rev ? null,
> +  srcOverride ? null,

Ah, problem is that `fetchFromGitea` is not available up there, your `fetchgit` ~~is a builtin.~~ is pulled in by callPackage because it is listed later as an argument? In this forgejo case, the top level is not a callPackage function, just a regular one.
