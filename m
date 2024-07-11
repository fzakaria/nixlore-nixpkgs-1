From: "carschandler" <carschandler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to add / run packages with pixi
Date: Thu, 11 Jul 2024 15:49:56 +0000
Message-ID: <316443.c2223296308@nixpkgs.nixlore.dev>
In-Reply-To: <316443@nixpkgs.nixlore.dev>
References: <316443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316443#issuecomment-2223296308
X-GitHub-Login: carschandler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any packages you install outside of nix that include pre-compiled binaries are going to give you trouble on NixOS. `pixi` is really just a little package manager has no concept of nix's inner workings. FHS environment should be a viable solution in theory, but I always ended up having trouble with it back when I tried it with `micromamba`. Another viable option is `nix-ld`/`nix-ld-rs`; it's working nicely for me... depending on what packages you're using, you may need to add some libraries to `programs.nix-ld.libraries` (I needed to add `pkgs.libGL` for one of my projects). A number of libraries are included by default and these can be found in the project's documentation. Including this in your system configuration should get you started:

```nix
programs = {
  nix-ld = {
    enable = true;
    libraries = [
      # pkgs.libGL, any other libraries your code may need...
      # See nix-alien and nix-autobahn for help finding which 
      # libraries you need to install... not sure the best way
      # to use these to find required libraries for Python packages
    ];
  };
};
```
