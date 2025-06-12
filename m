From: "wensimehrp" <wensimehrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openttd-jgrpp: clobbers `openttd` in PATH
Date: Thu, 12 Jun 2025 05:20:25 +0000
Message-ID: <414898.c2965152409@nixpkgs.nixlore.dev>
In-Reply-To: <414898@nixpkgs.nixlore.dev>
References: <414898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414898#issuecomment-2965152409
X-GitHub-Login: wensimehrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AUR's solution is to specify extra cmake flags and rename the executable.

```nix
let
  openttd-jgrpp = pkgs.openttd-jgrpp.overrideAttrs (oldAttrs: {
    cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
      "-DBINARY_NAME=openttd-jgrpp"
    ];
    meta = oldAttrs.meta // {
      mainProgram = "openttd-jgrpp";
    };
    # don't install the basesets after install
    postInstall = "";
    buildInputs = oldAttrs.buildInputs ++ [ pkgs.libGL ];
  });
  openttd = pkgs.openttd.overrideAttrs (oldAttrs: {
    buildInputs = oldAttrs.buildInputs ++ [ pkgs.libGL ];
  });
in
# rest of the file
```

This works for me. The extra `pkgs.libGL` build entry is for hardware acceleration support.
