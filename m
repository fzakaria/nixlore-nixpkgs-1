From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules: make `apply` mergeable
Date: Thu, 04 Apr 2024 16:47:10 +0000
Message-ID: <301472.c2037702922@nixpkgs.nixlore.dev>
In-Reply-To: <301472@nixpkgs.nixlore.dev>
References: <301472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301472#issuecomment-2037702922
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with checks that require either all definitions to have distinct `mkOrder` numbers.

Suppose I want to create a NixOS module that patches `java` command line to provide `java --my-fancy-dev-flag`, so I do this:
```
{lib, ...}: {
  config.programs.java.enable = true;
  options.programs.java.package = lib.mkOption {
    apply = old: old.override { ... };
  };

  # Don't use `nixpkgs.overlays` in case of invalidating the binary cache of packages depending on `pkgs.jdk`
  # config.nixpkgs.overlays = [(final: prev: { jdk = prev.jdk.override { ... }; })];
}
```

I want `apply` to be mergeable so that the module would not accidentally conflict with another module that also patches `programs.java.package`. How can I determine the `mkOrder` number if `options.programs.java.package` is an `endo` or `overlay` type?
