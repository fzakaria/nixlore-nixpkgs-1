From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-tree-sitter: init at 1.1.2
Date: Thu, 22 Aug 2024 01:25:56 +0000
Message-ID: <333951.rc1726041978@nixpkgs.nixlore.dev>
In-Reply-To: <333951.rc1720071320@nixpkgs.nixlore.dev>
References: <333951@nixpkgs.nixlore.dev> <333951.rc1720071320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333951#discussion_r1726041978
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kak-tree-sitter/package.nix b/pkgs/by-name/ka/kak-tree-sitter/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    hash = "sha256-wBWfSyR8LGtug/mCD0bJ4lbdN3trIA/03AnCxZoEOSA=";
> +  };
> +
> +  cargoHash = "sha256-OQPUWqJAts8DbFNSsC/CmMCbuZ9TVxRTR05O7oiodKI=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # Tree-Sitter grammars are C programs that need to be compiled

Hum, I am a bit skeptical about bringing a C compiler to the scope of a package.
To me it looks more natural to let this decision to the user.

Thinking in the perspective of a user of another distro like Ubuntu or Rhino, theey would install two packages: the C compiler and the kak-tree-sitter.
Maybe a smarter user would create a metapackage for declarative package installation - https://ayats.org/blog/declarative-ubuntu - but this is a whole another topic.

Point is, a typical user is expected to install both packages (plus some book-keeping like the wrapper you did).

Now, back to Nixpkgs.

Another problem is that we are creating an artificial dependency link here: ~if~ when tcc is updated, kak-tree-sitter will be needlessly recompiled (given that kak-tree-sitter does not use tcc as a real dependency upstream).

That being said, a better solution would be creating a third package, say `kak-tree-sitter-plus-tcc`, basically a wrapper that merges both packages in a `symlinkJoin`.
I did something like this in x16-emulator, remember me later.
