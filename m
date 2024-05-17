From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensorflow-bin: 2.15.0 -> 2.16.1
Date: Fri, 17 May 2024 09:18:37 +0000
Message-ID: <311945.rc1604615917@nixpkgs.nixlore.dev>
In-Reply-To: <311945.patch.9a6fd43a41a2@nixpkgs.nixlore.dev>
References: <311945@nixpkgs.nixlore.dev> <311945.patch.9a6fd43a41a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311945#discussion_r1604615917
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -113,7 +117,6 @@ in buildPythonPackage {
>          -e "s/Requires-Dist: numpy (.*)/Requires-Dist: numpy/"
>      )
>      wheel pack ./unpacked/tensorflow*
> -    mv *.whl $orig_name # avoid changes to the _os_arch.whl suffix

This was making the darwin build fail:
```
Unpacking to: unpacked/tensorflow-2.16.1...OK
Repacking wheel as ./tensorflow-2.16.1-cp311-cp311-macosx_12_0_arm64.whl...OK
mv: 'tensorflow-2.16.1-cp311-cp311-macosx_12_0_arm64.whl' and './tensorflow-2.16.1-cp311-cp311-macosx_12_0_arm64.whl' are the same file
```
Apparently, removing it does not make the linux builds fail, so I completely deleted it.
