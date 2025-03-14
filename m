From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildBazelPackage fails on Darwin
Date: Fri, 14 Mar 2025 18:21:15 +0000
Message-ID: <389886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389886
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildBazelPackage` rule fails on Darwin unless there is some explicit fixing up of libtool.

Around half the packages that use this rule have such a workaround:

 - [protoc-gen-js](https://github.com/NixOS/nixpkgs/blob/7d7f86a08e377a5c21042547df66b8d69a756a74/pkgs/by-name/pr/protoc-gen-js/package.nix#L20)
 - [tensorflow-probability](https://github.com/NixOS/nixpkgs/blob/7d7f86a08e377a5c21042547df66b8d69a756a74/pkgs/development/python-modules/tensorflow-probability/default.nix#L66)
 - [tensorflow](https://github.com/NixOS/nixpkgs/blob/7d7f86a08e377a5c21042547df66b8d69a756a74/pkgs/development/python-modules/tensorflow/default.nix#L275-L284)
 - [jaxlib](https://github.com/NixOS/nixpkgs/blob/7d7f86a08e377a5c21042547df66b8d69a756a74/pkgs/development/python-modules/jaxlib/default.nix#L418-L419)
 - [verible](https://github.com/simonchatts/nixpkgs/blob/e8c7283617b2da160ef253455ee8e9230d04a5db/pkgs/by-name/ve/verible/package.nix#L67) (once #389805 is merged)

but the other half don't, and explicitly restrict their platform to linux-only:

 - [bant](https://github.com/NixOS/nixpkgs/blob/7d7f86a08e377a5c21042547df66b8d69a756a74/pkgs/by-name/ba/bant/package.nix#L74)
 - [envoy](https://github.com/NixOS/nixpkgs/blob/7d7f86a08e377a5c21042547df66b8d69a756a74/pkgs/by-name/en/envoy/package.nix#L292-L295)
 - [fcitx5-mozc](https://github.com/NixOS/nixpkgs/blob/7d7f86a08e377a5c21042547df66b8d69a756a74/pkgs/by-name/fc/fcitx5-mozc/package.nix#L150)
 - [mozc](https://github.com/NixOS/nixpkgs/blob/7d7f86a08e377a5c21042547df66b8d69a756a74/pkgs/by-name/mo/mozc/package.nix#L107)
 - [perf_data_coverter](https://github.com/NixOS/nixpkgs/blob/7d7f86a08e377a5c21042547df66b8d69a756a74/pkgs/by-name/pe/perf_data_converter/package.nix#L75)
 - [tensorflow-lite](https://github.com/NixOS/nixpkgs/blob/7d7f86a08e377a5c21042547df66b8d69a756a74/pkgs/by-name/te/tensorflow-lite/package.nix#L105)

Is it worth making the Darwin libtool modification the default behavior?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/389886
