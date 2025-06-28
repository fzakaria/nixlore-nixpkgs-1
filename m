From: "PrestonHager" <PrestonHager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313: cython and pyliblo with liblo throws cython-0.29.37.1 not supported for interpreter python3.13 error
Date: Sat, 28 Jun 2025 17:40:50 +0000
Message-ID: <389149.c3015892950@nixpkgs.nixlore.dev>
In-Reply-To: <389149@nixpkgs.nixlore.dev>
References: <389149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389149#issuecomment-3015892950
X-GitHub-Login: PrestonHager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those looking for a fix, I had to use Python 3.12 to build Cython with liblo. As stated earlier in the thread, someone will likely need to debug this issue in depth for the liblo and cython libraries as there are too many build errors with liblo. The results will likely need some kind of patch in the upstream nixpkgs liblo.

Here's some nix code to switch over to Python 3.12, of course this only works if the other libraries you're using also work in 3.12. If you're using a package such as `carla` or `raysession`, you may need to write custom derivations for them, so take a look at their nix files to change the Python version.

```nix
pkgs.python313.withPackages (ps: with ps; [
  # packages go here
  pkgs.liblo
  pyliblo
  # etc...
];
```

Relevant libraries for those that want to look through the Python 3.13 build system with Cython:

 + https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/li/liblo/package.nix
 + https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pyliblo/default.nix

`pyliblo` looks like it already has two patches, so maybe look through those and see what they are for as well.
