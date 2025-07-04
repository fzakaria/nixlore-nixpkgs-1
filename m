From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightning-terminal: fixed building frontend and embedding it into backend
Date: Fri, 04 Jul 2025 22:42:30 +0000
Message-ID: <418337.rc2186168051@nixpkgs.nixlore.dev>
In-Reply-To: <418337.rc2183983538@nixpkgs.nixlore.dev>
References: <418337@nixpkgs.nixlore.dev> <418337.rc2183983538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418337#discussion_r2186168051
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
> @@ -75,24 +92,46 @@ buildGoModule rec {
>      versionCheckHook
>    ];

So, my test proposal is subtly brittle: `litd` fails to bind port 8080/tcp if a program of the build machine already listens on that port. That's because under the hood `testers.runCommand` is a fixed-output derivation, meaning the script is not run in a private network namespace, enabling it to access the Internet for instance.

The usual `runCommandWith` can be used instead, as it's run in a sandbox as expected:
```nix
  passthru.tests.litd-app =
    runCommandWith
      {
        name = "test-litd-app";
        derivationArgs = {
          nativeBuildInputs = [
            curl
            lightning-terminal
          ];
        };
      }
      ''
        litd \
          --uipassword=12345678 \
          --insecure-httplisten=127.0.0.1:8080 \
          --httpslisten= &
        sleep 2
        GETindexHTTPCode=$(curl -o /dev/null -w "%{http_code}" -Lv http://127.0.0.1:8080/index.html)
        if [ "$GETindexHTTPCode" = 200 ]; then
          touch $out
        fi
      '';
```
Again, this is mostly to test that `litd` is not obviously failing to embed `lightning-app`, but if there ever is a `services.litd`, this should be moved to a `nixosTests`.
