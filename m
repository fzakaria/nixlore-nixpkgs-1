From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: wrap with plugins, krita-plugin-gmic init at 3.2.4.1
Date: Fri, 09 Feb 2024 21:45:39 +0000
Message-ID: <285177.rc1484833976@nixpkgs.nixlore.dev>
In-Reply-To: <285177.rc1484636473@nixpkgs.nixlore.dev>
References: <285177@nixpkgs.nixlore.dev> <285177.rc1484636473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285177#discussion_r1484833976
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/wrapper.nix b/pkgs/applications/graphics/krita/wrapper.nix
> @@ -0,0 +1,28 @@
> +{ libsForQt5
> +, symlinkJoin
> +, makeWrapper
> +, unwrapped ? libsForQt5.callPackage ./. { }
> +, krita-plugin-gmic

```
warning: Git tree '/home/lelgenio/.local/mount/bigboy/projects/git/nixpkgs' is dirty
error:
       error: undefined variable 'krita-plugin-gmic'

       at /nix/store/qij6g3w0jp4cvqzavwdrz1lh3mc30rcj-source/pkgs/applications/graphics/krita/wrapper.nix:6:5:

            5| , plugins ? [
            6|     krita-plugin-gmic
             |     ^
            7|   ]
```

AttrSet de-structuring is recursive, the value in the plugins array **is** the one from the argument.

```nix
nix-repl> ({ a, b ? a }: b) { a = "A"; }
"A"
```
