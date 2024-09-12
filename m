From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qubes-vmm-xen: init at 4.19.0-5, qubes-seabios: init at 4.0.2
Date: Thu, 12 Sep 2024 18:35:08 +0000
Message-ID: <341429.c2346982945@nixpkgs.nixlore.dev>
In-Reply-To: <341429@nixpkgs.nixlore.dev>
References: <341429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341429#issuecomment-2346982945
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### TODO:

- [x] Make sure the patches are all the changes that must be made to the package. (and nothing is hiding on the RPM build spec)
- [x] Figure out `nixpkgs-vet`:
  > If the path being referenced is internal and has multiple uses, consider passing the file as an explicit `callPackage` argument in `pkgs/top-level/all-packages.nix`.
  - <del>I wonder how stupid would it be to do something like `makeXenPackage`.</del> Some other time, perhaps. Let's just not put it in `by-name` for now.
- [x] Test the custom hypervisor with #341215 and see if anything is fixed/broken when compared to vanilla Xen.
  - SeaBIOS needed patching.
- [x] Make sure `meta` is functional.
