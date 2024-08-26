From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Type checking is broken when using `oneOf`
Date: Mon, 26 Aug 2024 11:27:38 +0000
Message-ID: <337108.c2309978650@nixpkgs.nixlore.dev>
In-Reply-To: <337108@nixpkgs.nixlore.dev>
References: <337108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337108#issuecomment-2309978650
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu The error message is clearly wrong either way:

```
The option `nodes.machine.example.bar' does not exist.
```

But it's defined right here:

```
              options.example = lib.mkOption {
                description = "repro issue";
                type = lib.types.oneOf
                  [
                    (lib.types.submodule {
                      options = {
                        foo = lib.mkOption { };
                      };
                    })
                    (lib.types.submodule {
                      options = {
                        bar = lib.mkOption { };
                      };
                    })
                  ];
              };
```

If what @NobbZ says is right then this is a "broken as intended" and therefore "WONTFIX".

My current workaround is to remove the type with a comment like this:

```
      # Turned off type-checking until this type-checking bug is fixed:
      # https://github.com/NixOS/nixpkgs/issues/337108
      # type = import ../dnscheck/options.nix { inherit lib; };
```

I don't have any capacity for fixing this, but I find it important to report the bug either way.
