From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dicom2nifti: fix build and add osbm as maintainer
Date: Wed, 12 Feb 2025 14:32:19 +0000
Message-ID: <381453.rc1952771551@nixpkgs.nixlore.dev>
In-Reply-To: <381453.rc1952733081@nixpkgs.nixlore.dev>
References: <381453@nixpkgs.nixlore.dev> <381453.rc1952733081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381453#discussion_r1952771551
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dicom2nifti/default.nix b/pkgs/development/python-modules/dicom2nifti/default.nix
> @@ -39,24 +39,39 @@ buildPythonPackage rec {
>      scipy

your second comment didnt load when i sent my comment. sorry.

So tell me if im wrong please. The reason you asked for the runtime dependencies to be seperated out to dependencies attribute is because the builder doesnt need to have them during build time. And this would allow us to not propagate `buildInput` related stuff to the nixpkgs users because they wont be building the package only will be using it. Am i right?
