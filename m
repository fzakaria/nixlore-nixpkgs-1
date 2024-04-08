From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.jdk: add updateScript and a test
Date: Mon, 08 Apr 2024 14:50:16 +0000
Message-ID: <301653.c2042964865@nixpkgs.nixlore.dev>
In-Reply-To: <301653@nixpkgs.nixlore.dev>
References: <301653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301653#issuecomment-2042964865
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not change the built package in any way, but if you want to test the changes, you can try the following:

1. Check out this PR
    ```shell
    $ nix-shell -p gh --command 'gh pr checkout 302592'
    ```
2. [Test the update script](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript-execution):
    ```shell
    $ nix-shell maintainers/scripts/update.nix --argstr package jetbrains.jdk
    ```
3. Build the updated runtime package.
    ```shell
    $ nix-build -A jetbrains.jdk
    ```
4. [Run the NixOS tests](https://nixos.org/manual/nixos/stable/#sec-running-nixos-tests)
    ```shell
    $ nix-build -A nixosTests.jetbrains-jdk
    ```

Building the JDK takes a while, so skip 2 and 3 if you don’t want to test that 😄
