From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos-container,lsb-release}: use `substitute` rather than `substituteAll`, fix cross-compilation
Date: Wed, 03 Apr 2024 01:00:47 +0000
Message-ID: <300322.c2033356590@nixpkgs.nixlore.dev>
In-Reply-To: <300322@nixpkgs.nixlore.dev>
References: <300322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300322#issuecomment-2033356590
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while `substituteAll` implementation may be terrible, the interface is much nicer than using `substitute`. couldn't substitueAll be re implemented so that the key / value pairs just passed to substitute using  the `--subst-var-by` flag? like:

```nix
# some nix code 
substituteAllish {
 src = ./the/file;
 substitutions = {
   inherit coreutils;
   stuff = someComputation;
   etc.
 };
};
```
```nix
# substituteAllish mock implementation
{ lib, src, substitutions):
let
subs =  lib.flatten ( map (pair:  [ "--subst-var-by" pair.name pair.value ]) (lib.attrsets.attrsToList substitutions ));
in
substitute { inherit src; substitutions = subs; etc. }
```
?
