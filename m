From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Thu, 23 Oct 2025 08:27:22 +0000
Message-ID: <422272.c3435721128@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3435721128
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the counterside merging options using `recursiveUpdate` could probably lead to suprises.

I don't merge using `recursiveUpdate`, I merge using `recursiveUpdateUntil` that stops as soon as either side is an option definition. This way if you have something like

```nix
types.either (submodule {
  options.foo.bar.baz = mkOption {
    type = types.str;
    description = "A string option in foo.bar.";
  };
  options.foo.bar.corge = mkOption {
    type = types.int;
    description = "An int option in foo.bar.";
  };
}) (submodule {
  options.foo.bar.qux = mkOption {
    type = types.int;
    description = "An int option in foo.bar.";
  };
  options.foo.bar.corge.grault = mkOption {
    type = types.str;
    description = "A string option in foo.bar.corge.";
  };
})
```

then `getSubOptions []` will return

```nix
{
  foo.bar = {
    baz = …; # option from first submodule
    qux = …; # option from second submodule
    corge = …; # option from first submodule
    # foo.bar.corge.grault is missing since foo.bar.corge took precedence
  };
}
```
