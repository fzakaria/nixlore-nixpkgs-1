From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parsedmarc: fix and switch to OpenSearch
Date: Sat, 03 Feb 2024 10:07:07 +0000
Message-ID: <285840.rc1477034949@nixpkgs.nixlore.dev>
In-Reply-To: <285840.rc1476790910@nixpkgs.nixlore.dev>
References: <285840@nixpkgs.nixlore.dev> <285840.rc1476790910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285840#discussion_r1477034949
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
> @@ -1,3 +1,24 @@
> +{ pythonPackages }:
> +let
> +  packages = pythonPackages.overrideScope (final: prev: {

> Why is that? It works just fine and seems to be done in a few packages already.

You cannot have two versions of a Python module in the same environment. That could happen if parsedmarc is used together with another module that uses the elasticsearch module.
