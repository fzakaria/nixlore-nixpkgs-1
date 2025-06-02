From: "bjackman" <bjackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Mon, 02 Jun 2025 09:41:05 +0000
Message-ID: <408168.c2929716064@nixpkgs.nixlore.dev>
In-Reply-To: <408168@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#issuecomment-2929716064
X-GitHub-Login: bjackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Er, hold up a minute...
```nix
{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:bjackman/nixpkgs?ref=docopts-sh";
  };

  outputs = { self, nixpkgs }: {
    packages.x86_64-linux.default =
      let pkgs = import nixpkgs { system = "x86_64-linux"; };
      in pkgs.writeShellApplication {
        name = "hello";
        runtimeInputs = [ pkgs.docopts ];
        text = "source docopts.sh";
      };
  };
}
```

```
❯❯  nix build
warning: creating lock file '/tmp/nix-docopts-test/flake.lock': 
• Added input 'nixpkgs':
    'github:bjackman/nixpkgs/9f8d82883e6df7ca8634ddb291e7330c36309f67?narHash=sha256-iKknSQ583R9o0t9X/x18wEfZRCcXqhpWYeeY97jmaGw%3D' (2025-05-17)
error: builder for '/nix/store/dc9x9js9d1x399bv4alfdn5vm7g46inw-hello.drv' failed with exit code 1;
       last 7 log lines:
       >
       > In /nix/store/48j8rfz1xk0ihs25j35rc1kqagldc3dk-hello/bin/hello line 8:
       > source docopts.sh
       >        ^--------^ SC1091 (info): Not following: docopts.sh was not specified as input (see shellcheck -x).
       >
       > For more information:
       >   https://www.shellcheck.net/wiki/SC1091 -- Not following: docopts.sh was not...
       For full logs, run 'nix-store -l /nix/store/dc9x9js9d1x399bv4alfdn5vm7g46inw-hello.drv'.
```

Seems I did not test this properly before.
