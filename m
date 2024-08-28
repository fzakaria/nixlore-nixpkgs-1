From: "brsvh" <brsvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: guile-git-0.7.0
Date: Wed, 28 Aug 2024 02:32:57 +0000
Message-ID: <337090.c2313973725@nixpkgs.nixlore.dev>
In-Reply-To: <337090@nixpkgs.nixlore.dev>
References: <337090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337090#issuecomment-2313973725
X-GitHub-Login: brsvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may choose any commit of `libgit2` earlier than `1.8.1`, but ensure it’s not too outdated. For example, the parent of commit `2cc76299592fb976313830db8fd6e7887e492d35` is `a6c20a73872c4af66ec5489b7241030a155b24c3`.

If you're using Flake, you can add these versions as a new input.

flake.nix
``` Nix
{
  inputs = {
      old-libgit2.url = "github:NixOS/nixpkgs/a6c20a73872c4af66ec5489b7241030a155b24c3";
  };
}
```

Then, use an override to replace the `libgit2` used by `guile-git`.

old-guile-git-overlay.nix
``` Nix
final: prev:
let
  pkgs = import inputs.old-libgit2 {
    system = YOUR-ARCH;
  };
in
{
  guile-git = prev.guile-git.override { libgit2 = pkgs.libgit2; };  
}
```

Finally, apply it wherever you need to use it.

If you are not using Flake, I cannot provide advice on using `nix-channel` since I haven't used it myself.
