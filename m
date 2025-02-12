From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 14:53:04 +0000
Message-ID: <381453.rc1952812095@nixpkgs.nixlore.dev>
In-Reply-To: <381453.rc1952733081@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.rc1952733081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1952812095
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -39,24 +39,39 @@ buildPythonPackage rec {
>      scipy

[Directly underneath](https://github.com/NixOS/nixpkgs/blob/171b47803df9f2340b73aadd18e7f749a461dab0/pkgs/development/interpreters/python/mk-python-derivation.nix#L142) is also an explanation for when to use `dependencies`.

Ctrl + F'ing your way the same file will lead you to [this definition](https://github.com/NixOS/nixpkgs/blob/171b47803df9f2340b73aadd18e7f749a461dab0/pkgs/development/interpreters/python/mk-python-derivation.nix#L368), where you see that `dependencies` is joined with `propagatedBuildInputs`, meaning they are indeed both visible during the runtime.
