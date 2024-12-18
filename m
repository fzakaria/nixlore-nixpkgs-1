From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.32.08 -> 6.34.00
Date: Wed, 18 Dec 2024 22:28:12 +0000
Message-ID: <342062.rc1890910797@nixpkgs.nixlore.dev>
In-Reply-To: <342062.patch.de24042fede2@nixpkgs.nixlore.dev>
References: <342062@nixpkgs.nixlore.dev> <342062.patch.de24042fede2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342062#discussion_r1890910797
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
> @@ -81,37 +81,37 @@ stdenv.mkDerivation rec {
>      pkg-config
>      git
>    ];
> -  propagatedBuildInputs = [ nlohmann_json ];

I think this one is a regression:
```
CMake Error at /nix/store/pcbl527aznd07y7109mbhkv1za05bfhj-root-6.34.00/share/root/cmake/ROOTConfig-targets.cmake:763 (set_target_properties):
  The link interface of target "ROOT::ROOTEve" contains:

    nlohmann_json::nlohmann_json

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

Call Stack (most recent call first):
  /nix/store/pcbl527aznd07y7109mbhkv1za05bfhj-root-6.34.00/share/root/cmake/ROOTConfig.cmake:113 (include)
  CMakeLists.txt:127 (find_package)
```
