From: "mockuser404" <mockuser404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3*Packages.pymupdf: Runtime import failure in buildEnv
Date: Tue, 06 Aug 2024 08:42:41 +0000
Message-ID: <332384.c2270717037@nixpkgs.nixlore.dev>
In-Reply-To: <332384@nixpkgs.nixlore.dev>
References: <332384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332384#issuecomment-2270717037
X-GitHub-Login: mockuser404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I got it working with

```nix
    devShells.${system}.default = pkgs.mkShell {
      venvDir = "./venv";
      buildInputs = with pkgs.python312Packages; [
        venvShellHook
        python
        pymupdf
        icecream
      ];
      # ...
    };
```
It's not related to #332385 in any way then. I don't know enough nix to debug why this works and why the first doesn't, it is a bug so, I am leaving this issue open even though there is a workaround.
