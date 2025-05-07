From: "MultiCoreNop" <MultiCoreNop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS is heaven!
Date: Wed, 07 May 2025 19:30:08 +0000
Message-ID: <405030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405030
X-GitHub-Login: MultiCoreNop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I admit this is noise. Therefore, sorry - but really - how could I resist?!

**flake.nix**
```
{
  description = "NixOS is Heaven!";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/b000159bba69b0106a42f65e52dbf27f77aca9d3";
  };

  outputs = { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in
    {
      devShell.${system} = pkgs.mkShell {
        nativeBuildInputs = [ pkgs.gnugrep pkgs.coreutils ];
        shellHook = ''
          echo NixOS is $(grep narHash flake.lock | tail -c +21)
        '';
      };
    };
}
```

**output**
```
$ nix develop
NixOS is sha256-hEAvEN+y/OQ7wA7+u3bFJwXSe8yoSf2QaOMH3hyTJTQ=",
```

So - thanks to all contributors! Keep it that way! :-)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405030
