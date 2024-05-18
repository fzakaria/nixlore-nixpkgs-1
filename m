From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensorflow-bin: 2.15.0 -> 2.16.1
Date: Sat, 18 May 2024 19:16:43 +0000
Message-ID: <311945.rc1605884579@nixpkgs.nixlore.dev>
In-Reply-To: <311945.rc1604615917@nixpkgs.nixlore.dev>
References: <311945@nixpkgs.nixlore.dev> <311945.rc1604615917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311945#discussion_r1605884579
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

Is it the intention for `tensorflow-bin` to support multiple versions of tensorflow in a single nixpkgs revision (e.g. through overrides)? I see the attrset entries contain a "version" field. This change might be breaking non-default instantiations of tensorflow-bin, maybe we should test them and if they fail - make the `mv` conditional rather than remove it. I say "maybe" because I don't know if this feature actually has any users
