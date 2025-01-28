From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: 2.50pre20230112 -> 2.49.95-unstable-2024-12-28
Date: Tue, 28 Jan 2025 01:34:44 +0000
Message-ID: <377410.rc1931406935@nixpkgs.nixlore.dev>
In-Reply-To: <377410.patch.e7354817c72e@nixpkgs.nixlore.dev>
References: <377410@nixpkgs.nixlore.dev> <377410.patch.e7354817c72e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377410#discussion_r1931406935
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
> @@ -112,22 +106,6 @@ stdenv.mkDerivation {
> [...]
> -    + lib.concatMapStrings (x: ''
> -      (
> -        root="$PWD"
> -        cd modules/${x}
> -        autoreconf -f -i -I "$root/src" -I "$root/src/m4" -I "$root/src/glm4"
> -      )
> -    '') (builtins.filter shouldReconfModule withModules)
> -  );

was this 2.50 only?
