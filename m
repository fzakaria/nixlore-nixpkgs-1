From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/perlless: disable NixOS documentation
Date: Thu, 12 Dec 2024 10:37:36 +0000
Message-ID: <364544.patch.91103e7d7c7e@nixpkgs.nixlore.dev>
In-Reply-To: <364544@nixpkgs.nixlore.dev>
References: <364544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364544/commits/91103e7d7c7efe349834c44abf5d6f3e7496e4d7
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS documentation seems to come at the cost of another Perl dependency, and is currently not disabled-by-default in the `perlless` profile.

Consider this dependency path before the change:

```
$ nix why-depends .#some-image /nix/store/3vq9qasxlqpyq1k95nq3s13g2m6w59ay-perl-5.40.0
/nix/store/gn02dmslv3vihbwgfajws1g3ic9fj1m0-microvm-image-1-rc1
└───/nix/store/pmwncx8ja7h65zr0z9kvjncdxkymvd82-system-path
    └───/nix/store/mahxsvm46200qb879bxpdvpmamzss21c-nixos-help
        └───/nix/store/0ni8bklq7ykmbnidys169z1s9cagkm66-nixos-help
            └───/nix/store/ybl3snmpzjhna4vh8rs4zfrrky0q7xd4-w3m-0.5.3+git20230121
                └───/nix/store/3vq9qasxlqpyq1k95nq3s13g2m6w59ay-perl-5.40.0
```

After the change:

```
$ nix why-depends .#some-image /nix/store/3vq9qasxlqpyq1k95nq3s13g2m6w59ay-perl-5.40.0
'git+file:///some/path#some-image' does not depend on '/nix/store/3vq9qasxlqpyq1k95nq3s13g2m6w59ay-perl-5.40.0'
```
---
 nixos/modules/profiles/perlless.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
index c331a9088267..4920af42011f 100644
--- a/nixos/modules/profiles/perlless.nix
+++ b/nixos/modules/profiles/perlless.nix
@@ -15,6 +15,7 @@
   boot.loader.grub.enable = lib.mkDefault false;
   environment.defaultPackages = lib.mkDefault [ ];
   documentation.info.enable = lib.mkDefault false;
+  documentation.nixos.enable = lib.mkDefault false;
 
   # Check that the system does not contain a Nix store path that contains the
   # string "perl".
