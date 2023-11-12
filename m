From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Test the perf impact of inheriting from lib
Date: Sun, 12 Nov 2023 02:14:25 +0000
Message-ID: <266886.rc1390317765@nixpkgs.nixlore.dev>
In-Reply-To: <266886.rc1390310473@nixpkgs.nixlore.dev>
References: <266886@nixpkgs.nixlore.dev> <266886.rc1390310473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266886#discussion_r1390317765
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -3,6 +3,42 @@
>  stdenv:
>  
>  let
> +  inherit (lib)

Uh, this PR adds 118 lines.  I don't consider that concise.

Using `with` instead, to eliminate those 118 lines, would make the code significantly less-readable.  Also I don't think cppnix has tvix's optimization that makes non-nested `with` statements as efficient as `let inherit`.
