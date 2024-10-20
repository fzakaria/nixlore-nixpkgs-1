From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reference to `elixir` is not substitued in `elixir-ls` launch script
Date: Sun, 20 Oct 2024 10:50:50 +0000
Message-ID: <349446.c2424838990@nixpkgs.nixlore.dev>
In-Reply-To: <349446@nixpkgs.nixlore.dev>
References: <349446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349446#issuecomment-2424838990
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In your flake, you replace nixpkgs url with the url of your PR, and then you should have the elixir-ls that you built

I managed it with the following:

```nix
pkgs-unstable' =
  (import nixpkgs {
    system = "x86_64-linux";
  }).applyPatches
    {
      name = "nixpkgs-patched";
      src = inputs.nixpkgs;
      patches = [
        (builtins.fetchurl {
          url = "https://github.com/NixOS/nixpkgs/commit/e592a523114e3f2d02d61717e4cb9c514710c3db.patch";
          sha256 = "1wdfa9a4fgzkhr8v59vv4wy5qhx8d8b7f43prjm8z2jp8r00slj6";
        })
        (builtins.fetchurl {
          url = "https://github.com/NixOS/nixpkgs/commit/435051f990d1cbf724a8973e6d8449f686cba18f.patch";
          sha256 = "0jasncsm472xadf6fssl7y5nsyzq28bbp3y99z71jnlxg6g1vhgp";
        })
      ];
    };
pkgs-unstable = import pkgs-unstable' {
  system = "x86_64-linux";
};
```
