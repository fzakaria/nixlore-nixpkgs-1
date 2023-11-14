From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Suppress spammy warnings
Date: Tue, 14 Nov 2023 02:08:51 +0000
Message-ID: <266995.rc1391894634@nixpkgs.nixlore.dev>
In-Reply-To: <266995.rc1391806941@nixpkgs.nixlore.dev>
References: <266995@nixpkgs.nixlore.dev> <266995.rc1391806941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266995#discussion_r1391894634
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -290,6 +290,22 @@ in buildPythonPackage rec {
> [...]
> +    "-Wno-deprecated-declarations"
> +    "-Wno-defaulted-function-deleted"
> +    "-Wno-pass-failed"
> +  ] ++ [
> +    "-Wno-unused-command-line-argument"
> +    "-Wno-maybe-uninitialized"
> +    "-Wno-uninitialized"
> +    "-Wno-array-bounds"

I only got rid of the absolute worst spammy warnings, I see no reason to get rid of them all.
