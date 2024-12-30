From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgdb: fix compilation with GCC14
Date: Mon, 30 Dec 2024 13:16:31 +0000
Message-ID: <369323.rc1899537817@nixpkgs.nixlore.dev>
In-Reply-To: <369323.patch.6245ca9cbbb4@nixpkgs.nixlore.dev>
References: <369323@nixpkgs.nixlore.dev> <369323.patch.6245ca9cbbb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369323#discussion_r1899537817
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgdb/gcc14.patch b/pkgs/by-name/cg/cgdb/gcc14.patch
> @@ -0,0 +1,13 @@
> +diff --git a/configure b/configure

I didn't realize before -- but you can use `autoreconfHook` in `nativeBuildInputs` and it will regenerate `configure` and fix many of the checks that result in compile errors.

I noticed that readline wasn't getting detected but after autoreconfHook it is detected but then there is a different issue that needs to be fixed.
