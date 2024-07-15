From: "Nambers" <Nambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python withPackages will reset/disable override
Date: Mon, 15 Jul 2024 21:28:43 +0000
Message-ID: <324974.c2229472804@nixpkgs.nixlore.dev>
In-Reply-To: <324974@nixpkgs.nixlore.dev>
References: <324974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324974#issuecomment-2229472804
X-GitHub-Login: Nambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround by @Antares0982
add following snippet
```nix
override (oldAttr: {
    self = myPython;
})
```
e.g.:
```nix
let
  pkgs = import <nixpkgs> { };
  myPython = ((pkgs.python311.override (oldAttr: {
     self = myPython;       
     sourceVersion = {
          major = "3";
          minor = "11";
          patch = "1";
          suffix = "";
        };
      })).overrideAttrs(oldAttrs: 
        {
          src = pkgs.fetchFromGitHub {
            owner = "python";
            repo = "cpython";
            rev = "v3.11.8";
          };
        }));
  myPythonWithPackages = myPython.withPackages (pypkgs: with pypkgs; [pip]);
in
pkgs.mkShell {
  packages = [
    myPythonWithPackages
  ];
}
```
ref: https://github.com/NixOS/nixpkgs/blob/ccb1f96597312925b921f21461f713691c6050f0/pkgs/development/interpreters/python/passthrufun.nix#L85

I don't know if this is as-design or not.
