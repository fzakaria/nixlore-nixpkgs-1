From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: fix compilation with GCC14
Date: Mon, 30 Dec 2024 14:13:17 +0000
Message-ID: <369323.rc1899571137@nixpkgs.nixlore.dev>
In-Reply-To: <369323.rc1899537817@nixpkgs.nixlore.dev>
References: <369323@nixpkgs.nixlore.dev> <369323.rc1899537817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369323#discussion_r1899571137
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgdb/gcc14.patch b/pkgs/by-name/cg/cgdb/gcc14.patch
> @@ -0,0 +1,13 @@
> +diff --git a/configure b/configure

> I tried to do that before, but couldn't get it to work. It seems as if `config/readline_check_version.m4` also gets replaced with an incompatible version in that case, despite [the upstream patch](https://github.com/cgdb/cgdb/pull/368). So I opted for the easier route for now, which is not to regenerate the autoconf infra.

oh -- I missed this comment. that makes sense, so it is linking with readline. sounds good.
