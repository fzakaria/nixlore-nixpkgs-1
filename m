From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xz-5.6.x is trojaned (CVE-2024-3094)
Date: Wed, 03 Apr 2024 13:02:13 +0000
Message-ID: <300055.c2034546410@nixpkgs.nixlore.dev>
In-Reply-To: <300055@nixpkgs.nixlore.dev>
References: <300055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300055#issuecomment-2034546410
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another quick mitigation without mass rebuild is to pin Nixpkgs

For people that want to update xz without doing mass-rebuild while still getting the very latest nixpkgs, I would expect something like this to work (not tested):
```
  system.replaceRuntimeDependencies = [({
    original = pkgs.xz;
    replacement = pkgs.xz.overrideAttrs (rec {
      # put any version you like
      version = "5.4.6";
      src = fetchgit {
        url = "https://git.tukaani.org/xz.git";
        rev = "v${version}";
        hash = "sha256-uMUwR1I42R4hip5bJ1KOBKLZd9bb683z7xKeyB3M1Qg=";
      };
    });
  })];
```
