From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duplicity: 0.8.23 -> 2.2.3
Date: Wed, 03 Jul 2024 09:22:26 +0000
Message-ID: <299405.rc1663870005@nixpkgs.nixlore.dev>
In-Reply-To: <299405.patch.74228bb627b3@nixpkgs.nixlore.dev>
References: <299405@nixpkgs.nixlore.dev> <299405.patch.74228bb627b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299405#discussion_r1663870005
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
> @@ -80,51 +88,54 @@ python3.pkgs.buildPythonApplication rec {
>      par2cmdline # Add 'par2' to PATH.
>    ] ++ lib.optionals stdenv.isLinux [
>      util-linux # Add 'setsid' to PATH.
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    getconf
>    ] ++ (with python3.pkgs; [
>      lockfile
>      mock

Looking at the diff `future` and `mock` should no longer be necessary:

https://gitlab.com/duplicity/duplicity/-/compare/rel.0.8.23...rel.2.2.3#58ef006ab62b83b4bec5d81fe5b32c3b4c2d1cc2
