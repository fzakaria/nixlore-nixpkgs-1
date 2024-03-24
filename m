From: "raph-rc" <raph-rc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] espanso: from 2.1.8 -> 2.2.1
Date: Sun, 24 Mar 2024 20:00:01 +0000
Message-ID: <298530.c2016926651@nixpkgs.nixlore.dev>
In-Reply-To: <298530@nixpkgs.nixlore.dev>
References: <298530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298530#issuecomment-2016926651
X-GitHub-Login: raph-rc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Alright so I removed the formatting changes and updated the Cargo.lock with another commit but now I run into this error when attempting `nix-build --attr pkgs.espanso.passthru.tests`:~ 

```
error: cannot evaluate a function that has an argument without a value ('lib')
       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/language/constructs.html#functions.

       at /home/raphchr/nixpkgs/pkgs/applications/office/espanso/default.nix:1:3:

            1| { lib
             |   ^
            2| , coreutils
```

~from a quick search it seems that this is caused by the package being designed to by build by `pkgs.CallPackage`. However, I do not know how to run the tests with that approach. Any help/links to docs would be greatly appreciated. Otherwise, I think that this is ready to go.~

edit: figured out I was calling the tests from the wrong location. They seem to build fine with some warnings, apologies for the confusion.
