From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] casadi: build on darwin
Date: Mon, 12 Aug 2024 08:15:31 +0000
Message-ID: <333314.rc1713335304@nixpkgs.nixlore.dev>
In-Reply-To: <333314.rc1712749190@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev> <333314.rc1712749190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314#discussion_r1713335304
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
> @@ -30,7 +30,7 @@
>    #sundials,
>    superscs,
>    spral,
> -  swig,

it is not: swig 3 generated code contains things in C++ std which were removed in C++17, so it won't build on darwin.
But you're totally right: it looks like it is separate, so I'm adding a comment to document that.
