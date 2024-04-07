From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Sun, 07 Apr 2024 08:17:26 +0000
Message-ID: <294933.c2041363284@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2041363284
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit dissastifying to accept that the hash is going to break as part of the automatic update in future. It might be preferable to just accept that we can't syncronise with CRAN for this package in a sensible way and do:
```
     arrow = old.arrow.overrideAttrs (attrs: {
      src = pkgs.arrow-cpp.src;
      prePatch = "cd r";
      postPatch = ''
        patchShebangs configure
      '';
      buildInputs = attrs.buildInputs ++ [
        pkgs.arrow-cpp
      ];
    });
```
Then we won't have any regular breakages.
