From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-vscode.cpptools fails with Error: EROFS: read-only file system, chmod
Date: Mon, 20 May 2024 15:57:54 +0000
Message-ID: <311425.c2120740684@nixpkgs.nixlore.dev>
In-Reply-To: <311425@nixpkgs.nixlore.dev>
References: <311425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311425#issuecomment-2120740684
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnRTitor I'm replying to your comment here https://github.com/NixOS/nixpkgs/pull/311695#issuecomment-2117810291

I can reproduce this with the following:

```console
[jkolb@nixos:~/blah]$ nix flake init --template "github:nixvital/flake-templates#cpp-starter-kit"
[jkolb@nixos:~/blah]$ code .
```

Attached is the flake I end up with.
[blah.tar.gz](https://github.com/NixOS/nixpkgs/files/15379146/blah.tar.gz)

My system packages are the following:

```nix
environment.systemPackages = with pkgs; [
    cntr # Use with breakpointHook for nixpkg debugging
    #cmake
    direnv
    nix-diff
    nix-direnv
    docker-compose
    gdb
    #(gdb.override { enableDebuginfod = true; })
    gitFull
    gnumake
    graphviz xdot
    htop
    lldb
    nix-output-monitor
    pkg-config
    ripgrep
    nil
    rustup
    zip
    wget
    firefox
    wl-clipboard
    (vscode-with-extensions.override {
      vscodeExtensions = with vscode-extensions; [
#        jnoortheen.nix-ide
#	vadimcn.vscode-lldb
#        ms-python.python
#        ms-azuretools.vscode-docker
#        ms-vscode-remote.remote-ssh
        #xaver.clang-format
#        ms-vscode.cmake-tools
        ms-vscode.cpptools
#	ms-vscode.hexeditor
        #arrterian.nix-env-selector
#        rust-lang.rust-analyzer
      ];
    })
  ];
```
