From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qpdf: split outputs; modernize
Date: Sun, 14 Jul 2024 20:27:18 +0000
Message-ID: <326390.rc1677200188@nixpkgs.nixlore.dev>
In-Reply-To: <326390.patch.f9330b606583@nixpkgs.nixlore.dev>
References: <326390@nixpkgs.nixlore.dev> <326390.patch.f9330b606583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326390#discussion_r1677200188
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qpdf/default.nix b/pkgs/development/libraries/qpdf/default.nix
> @@ -11,20 +11,31 @@
> [...]
> +    "dev"
> +    "doc"
> +    "lib"
> +    "man"
> +    "out"
> +  ];
> +
> +  nativeBuildInputs = [ cmake perl versionCheckHook ];

If [the docs for versionCheckHook](https://github.com/NixOS/nixpkgs/blob/7e7c39ea35c5cdd002cd4588b03a3fb9ece6fad9/doc/hooks/versionCheckHook.section.md?plain=1#L16-L19) are correct, then you should do:

```suggestion
  nativeBuildInputs = [
    cmake
    perl
  ];
  
  nativeInstallCheckInputs = [
    versionCheckHook
  ];
  doInstallCheck = true;

```
