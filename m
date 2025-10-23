From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] `buildPythonPackage` , `buildPythonApplication`: take `installCheck`-related attributes directly
Date: Thu, 23 Oct 2025 12:20:00 +0000
Message-ID: <324124.c3436635069@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124#issuecomment-3436635069
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reopened this PR to prepare for future adoption of fixed-point arguments (`buildPythonPackage (finalAttrs: { })`) and `<pkg>.overrideAttrs`.
- #271387
- #379602

Since the `finalAttrs` are from `stdenv.mkDerivation`, we will have `finalAttrs.doInstallCheck`, `finalAttrs.installCheckInputs`. For example, when #271387 merged, there will be expressions like
```nix
buildPythonPackage (finalAttrs: {
  doCheck = false;
  checkInputs = lib.optionals finalAttrs.doInstallCheck [
    # installCheckInputs elements
  ];
  passthru = {
    tests = {
      python-check = finalAttrs.finalPackage.overrideAttrs {
        doInstallCheck = true;
      };
    };
  };
});
```
