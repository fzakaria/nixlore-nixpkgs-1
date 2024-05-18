From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensorflow-bin: 2.15.0 -> 2.16.1
Date: Sat, 18 May 2024 19:12:33 +0000
Message-ID: <311945.rc1605884171@nixpkgs.nixlore.dev>
In-Reply-To: <311945.rc1604615917@nixpkgs.nixlore.dev>
References: <311945@nixpkgs.nixlore.dev> <311945.rc1604615917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311945#discussion_r1605884171
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -113,7 +117,6 @@ in buildPythonPackage {
>          -e "s/Requires-Dist: numpy (.*)/Requires-Dist: numpy/"
>      )
>      wheel pack ./unpacked/tensorflow*
> -    mv *.whl $orig_name # avoid changes to the _os_arch.whl suffix

Apparently this was introduced specifically for darwin: https://github.com/NixOS/nixpkgs/pull/178535/commits/6a2dad3a376454f3979982a0e00aa2d89fe55fef
