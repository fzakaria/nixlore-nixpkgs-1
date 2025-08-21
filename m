From: "meditans" <meditans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emscriptenPackages.zlib is broken again
Date: Thu, 21 Aug 2025 09:52:24 +0000
Message-ID: <339349.c3209823267@nixpkgs.nixlore.dev>
In-Reply-To: <339349@nixpkgs.nixlore.dev>
References: <339349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339349#issuecomment-3209823267
X-GitHub-Login: meditans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected this using this script:
```nushell
#!/usr/bin/env nu

let result = nix build .#emscriptenPackages.zlib | complete | get exit_code

if $result == 0 {
  print "The build was executed correctly"
} else {
  print "The build process failed"
}

let remaining_space = sys disks | where mount == "/" | get free | first
print $'Remaining space on disk: ($remaining_space)'

if $remaining_space < 20GB {
  print "Garbage collecting to reclaim some space"
  sudo nix-collect-garbage -d
}

exit $result
```
and the result was:
```
e2a3d8a65702687941929096840c903e2e0ed82d is the first bad commit
commit e2a3d8a65702687941929096840c903e2e0ed82d
Author: Will Cohen <willcohen@users.noreply.github.com>
Date:   Tue May 6 13:23:02 2025 -0400

    binaryen: 120_b -> 123;

 pkgs/development/compilers/binaryen/default.nix | 58 ++++++++++++-------------
 1 file changed, 29 insertions(+), 29 deletions(-)
bisect found first bad commit
```
I think in the greater context of moving `emscripten` from version `3.*` to version `4.*`. @willcohen would you happen to know how the zlib build could be fixed?
