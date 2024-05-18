From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensorflow-bin: 2.15.0 -> 2.16.1
Date: Sat, 18 May 2024 21:18:58 +0000
Message-ID: <311945.rc1605898276@nixpkgs.nixlore.dev>
In-Reply-To: <311945.rc1604615917@nixpkgs.nixlore.dev>
References: <311945@nixpkgs.nixlore.dev> <311945.rc1604615917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311945#discussion_r1605898276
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

Well, as it was introduced as a "fix" for darwin (which it probably was at the time), I assume than we can remove it now... as it is the cause of this new failure.
What is your take on this @veprbl ?
