From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsedmarc: fix and switch to OpenSearch
Date: Sat, 03 Feb 2024 09:22:19 +0000
Message-ID: <285840.rc1477028130@nixpkgs.nixlore.dev>
In-Reply-To: <285840.rc1476790910@nixpkgs.nixlore.dev>
References: <285840@nixpkgs.nixlore.dev> <285840.rc1476790910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285840#discussion_r1477028130
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
> @@ -1,3 +1,24 @@
> +{ pythonPackages }:
> +let
> +  packages = pythonPackages.overrideScope (final: prev: {

Why is that? It works just fine and seems to be done in a few packages already.

Maybe? I don't use it any other way than as a server.

Overriding in `all-packages.nix` feels like a definite anti-pattern, since it means what you're seeing in the package file isn't what you expect. The sane alternative I can think of is to create new packages with the version pinned, but that seemed a bit unnecessary for just one package.
