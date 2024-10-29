From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Orca-Slicer 2.2.0 MeshBoolean.cpp
Date: Tue, 29 Oct 2024 20:45:05 +0000
Message-ID: <352078.c2445295506@nixpkgs.nixlore.dev>
In-Reply-To: <352078@nixpkgs.nixlore.dev>
References: <352078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352078#issuecomment-2445295506
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look the patches applied in the PR:
```nix
    patches = [
      # Fix for webkitgtk linking
      ./0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch

      ./dont-link-opencv-world.patch
    ];
```
the patches are the ones in https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/misc/bambu-studio

I'm able to build and run 2.2.0 in my fork with that.
