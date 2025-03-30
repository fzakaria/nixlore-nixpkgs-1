From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: 0.6.0-unstable-2025-03-18 -> 0.7.0
Date: Sun, 30 Mar 2025 01:20:03 +0000
Message-ID: <394162.c2764327335@nixpkgs.nixlore.dev>
In-Reply-To: <394162@nixpkgs.nixlore.dev>
References: <394162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394162#issuecomment-2764327335
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried patching the code to revert the removal of PKG code but now it fails to build due to CryptoPP:
```
{ ... }:
final: prev: {
  shadps4 = prev.shadps4.overrideAttrs (oa: {
    version = "0.7.1-unstable-2025-03-29";

    src = prev.fetchFromGitHub {
      owner = "shadps4-emu";
      repo = "shadPS4";
      rev = "3f33d218b35fcf7af7ca445c80a1f711eb77e474";
      fetchSubmodules = true;
      hash = "sha256-2sUI9+71GnrELcH4Pe0ZpNLjVYcejnJHaGCEbN8k2+I=";
    };

    patches = (builtins.filter (x: ! prev.lib.hasSuffix "laptop-controls.patch" x) oa.patches or []) ++ [
      (prev.fetchpatch {
        name = "restore-pkg-install.patch";
        url = "https://github.com/shadps4-emu/shadPS4/commit/993d11d256ce799e19afea840fa8cac6a0c5e458.patch";
        hash = "sha256-pCA6vUbu0HgqumJN7/LGSRcToMNooULTvzYO6bO1QYo=";
      })
    ];
  });
}
```
