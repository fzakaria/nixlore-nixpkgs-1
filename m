From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: Suppress spammy warnings
Date: Mon, 13 Nov 2023 23:26:50 +0000
Message-ID: <266995.rc1391808983@nixpkgs.nixlore.dev>
In-Reply-To: <266995.rc1391806941@nixpkgs.nixlore.dev>
References: <266995@nixpkgs.nixlore.dev> <266995.rc1391806941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266995#discussion_r1391808983
X-GitHub-Login: Artturin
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

Is there a `-Wall` somewhere in the code?


Yep many

```
rg "\-Wall" | wc -l
188
```
