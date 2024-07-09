From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6: fix builds by using python311
Date: Tue, 09 Jul 2024 17:22:08 +0000
Message-ID: <324235.c2218273931@nixpkgs.nixlore.dev>
In-Reply-To: <324235@nixpkgs.nixlore.dev>
References: <324235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324235#issuecomment-2218273931
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with a custom scope like this:

```nix
nixpkgs.overlays = [
  (self: super:
    let
      python311Scope = self.lib.makeScope self.newScope (scope: {
        python3 = self.python311;
        python3Packages = self.python311Packages;
        sphinx = scope.python3Packages.toPythonApplication scope.python3Packages.sphinx;

        rocmPackages = self.recurseIntoAttrs (scope.callPackage "${nixpkgsLocation}/pkgs/development/rocm-modules/6" { });
      });
    in
    {
      rocmPackages = python311Scope.rocmPackages;
    })
];
```

I'm also still getting complaints about `recommonmark` not being found. There seems to be something else going on here...
