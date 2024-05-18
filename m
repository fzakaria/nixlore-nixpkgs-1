From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensorflow-bin: 2.15.0 -> 2.16.1
Date: Sat, 18 May 2024 19:10:13 +0000
Message-ID: <311945.rc1605883870@nixpkgs.nixlore.dev>
In-Reply-To: <311945.patch.9a6fd43a41a2@nixpkgs.nixlore.dev>
References: <311945@nixpkgs.nixlore.dev> <311945.patch.9a6fd43a41a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311945#discussion_r1605883870
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -168,6 +171,7 @@ in buildPythonPackage {
>          "$out/${python.sitePackages}/tensorflow/python/saved_model"
>          "$out/${python.sitePackages}/tensorflow/python/util"
>          "$out/${python.sitePackages}/tensorflow/tsl/python/lib/core"
> +        "$out/${python.sitePackages}/tensorflow.libs/"

A note for later: I think it's best that we get rid of the custom fixup logic. There are many other places in nixpkgs where implement a similar logic, which was the motivation for the now-abandoned https://github.com/NixOS/nixpkgs/pull/297590
