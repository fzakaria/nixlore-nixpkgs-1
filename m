From: "yaner-here" <yaner-here@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_cudatoolkit_12.4_=E2=86=92_12.6?=
Date: Thu, 23 Jan 2025 04:00:18 +0000
Message-ID: <374573.c2608804027@nixpkgs.nixlore.dev>
In-Reply-To: <374573@nixpkgs.nixlore.dev>
References: <374573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374573#issuecomment-2608804027
X-GitHub-Login: yaner-here
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cedric-lamalle Since you have enabled the `flake` feature, I guess you should execute `nixos-rebuild switch` with option `--flake /etc/nixos`.

```
  environment.shellAliases = {
    # Without Flake
    nixbuild = "sudo nixos-rebuild switch --option substituters 'https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store'";
    
    # With Flake
    nixbuild-flake = "sudo nix flake update --flake /etc/nixos && sudo nixos-rebuild switch --flake /etc/nixos --option substituters 'https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store'";
  };
```
