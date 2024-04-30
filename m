From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: python*Packages.tensorflow-bin for aarch64-darwin
Date: Tue, 30 Apr 2024 23:46:59 +0000
Message-ID: <308125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308125
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

I've been able to get this to build. Here's a sample override for cfd6b5fc90b15709b780a5a1619695a88505a176

```nix
{ lib
, fetchurl
, hostPlatform
, python3
}:

# Python packages
let

  tensorflow-aarch64-sources = {
    "2.15.0" = {
      "3.10" = {
        prefix = "98/35/844093df99983773f2c33be2f332047e1a531998f67da712358250cbf5e8";
        hash = "sha256-zftM2A3f3xiSEvTjdHpEBHAtWMxqNGq4iHvVZ8oyhPg=";
      };
    };
  };

  tensorflow-bin = python3.pkgs.tensorflow-bin.overridePythonAttrs (old:
    {
      meta = old.meta or { } // {
        platforms = old.meta.platforms or [ ] ++ [
          "aarch64-darwin"
        ];
      };
    } // lib.optionalAttrs (hostPlatform.isDarwin && hostPlatform.isAarch64) {
      src =
        let
          inherit (python3) pythonVersion;
          pyVerNoDot = lib.replaceStrings [ "." ] [ "" ] pythonVersion;
          name = "tensorflow_macos-${old.version}-cp${pyVerNoDot}-cp${pyVerNoDot}-macosx_12_0_arm64.whl";
          details = tensorflow-aarch64-sources.${old.version}.${pythonVersion};
        in
        fetchurl {
          inherit name;
          url = "https://files.pythonhosted.org/packages/${details.prefix}/${name}";
          hash = details.hash or lib.fakeHash;
        };
      preConfigure = lib.replaceStrings
        [ "mv *.whl $orig_name" ]
        [ "[[ -f $orig_name ]] || mv *.whl $orig_name" ]
        old.preConfigure;
    });

in
tensorflow-bin
```

I'm happy to make the PR, if maintainers are willing to review? @jyp @abbradar

(I was unable to access old wheels from the googleapis URLs, hence using pypi.)

**Metadata**

* homepage URL: http://tensorflow.org
* source URL: (binary: see above)
* license: asl20
* platforms: this issue is for darwin

This is already supported for x86_64 (linux and darwin) in https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/python-modules/tensorflow/bin.nix

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308125
