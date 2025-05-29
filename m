From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modules.nixosTest.setPackage: init
Date: Thu, 29 May 2025 19:30:28 +0000
Message-ID: <299542.c2920377787@nixpkgs.nixlore.dev>
In-Reply-To: <299542@nixpkgs.nixlore.dev>
References: <299542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299542#issuecomment-2920377787
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That works, but you wouldn't actually have to use a module argument anymore.
Instead, you could skip the indirection, move the `services.discourse.package` definition to the caller:
```nix
passthru = {
  tests = {
    nixos = nixosTests.discourse.extendNixOS {
      module = {
        services.discourse.package = finalAttrs.finalPackage;
      };  
    };
  };
};
```

If you don't have `finalAttrs`, setting `pkgs.discourse` isn't quite as useful. It would make `pkgsLLVM.discourse.tests.nixos` more truthful, but not `(pkgs.discourse.overrideAttrs f).tests.nixos`.
By the looks of it, you can add `finalAttrs:` to the `stdenv.mkDerivation` call.
