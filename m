From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cygwin: add as a cross-compilation target, and get bash.exe to compile
Date: Thu, 19 Dec 2024 09:41:14 +0000
Message-ID: <354137.rc1891454325@nixpkgs.nixlore.dev>
In-Reply-To: <354137.patch.85dd4c2a0385@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev> <354137.patch.85dd4c2a0385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137#discussion_r1891454325
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/cygwin/default.nix b/pkgs/os-specific/windows/cygwin/default.nix
> @@ -10,56 +10,77 @@
> [...]
> +      "--enable-static"
> +      "--disable-dumper"
> +      "--with-cross-bootstrap"
> +      "ac_cv_prog_CC=gcc"
> +    ];
> +  };
> +in
> +# TODO: Is there something like nix-support which would achieve this better?

Could you just link the appropriate paths in postInstall in the main derivation?
