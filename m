From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Wed, 30 Jul 2025 06:32:09 +0000
Message-ID: <394838.c3135021649@nixpkgs.nixlore.dev>
In-Reply-To: <394838@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#issuecomment-3135021649
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst is there anywhere some documentation on how to extend the python package set?

What I need documentation on: how do I simply add a python package to nixpkgs's python package collection, that I can then use as a python-only dependency?

Lets say I create a python package (nix file!) like so (which I have successfully done after spending 2 hours on figureing out how to do this without using `pkgs.python3`, namely by using `disabled = python.pythonOlder "3.7"`, so that it does not try to build and fail with python 2) :

```
{
  buildPythonPackage,
  python,
  pythonPkgA,
  pythonPkgB,
  ...
}:

buildPythonPackage rec {
  ...
  disabled = python.pythonOlder "3.7";
  dependencies = [ pythonPkgA pythonPkgB ];
}  
```

I have not found documentation on how I can import this file. If `pythonPkgA` and `pythonPkgB` are python packages they won't be found when one uses `pkgs.callPackage`. They will only be found when one uses `pkgs.python3Packages.callPackage` which no longer works since 25.05, apparently because of the change in this pull request?

And I figured this one out (that I can use `pkgs.python3Package.callPackage` to import a file that builds a python package with `buildPythonPackage`) only because I looked into the nixpkgs code. Many users of nix look into the nixpkgs code, because they have no idea on how to find documentation on what they are trying to do. And when we do, we cannot distinguish between "implementation details" and the proper way of doing things...

The same issue prevents me from using a nixpkgs overlay to make the package appear under `pkgs.myPackage`. But I don't really want that anyways. What I really want is (**using a nixpkgs overlay**) to make my package appear under `pkgs.python3Packages.myPackage` (metaphorically speaking I guess since python3Packages is deprecated?), so that I can then use it within another python package:

```
{
  buildPythonPackage,
  myPackage,
  ...
}:

buildPythonPackage rec {
  ...
  dependencies = [ myPackage ];
}  
```

I guess I won't be the only one with this issue. This pull request introduced a breaking change for anyone who used `pkgs.python3Packages.callPackage` to supply python dependencies to `buildPythonPackage`.

In any case it would be great if there was documentation out there on this, especially after such a drastic change. Most examples by users on the internet, the wiki and in github issues still use `pkgs.python3Packages.callPackage`. 

In fact it is hard to find how to even build a python package with python3. In my case `buildPythonPackage` used python2 (and failed) until I added `disabled = python.pythonOlder "3.7";`. The real reason is probably that I was not able to find documentation on `buildPythonPackage` maybe? I had to just wade through the nixpkgs code, and then to google `buildPythonPackage disabled` to get a working example. Most examples however had `disabled = python3.pythonOlder "3.7"`, which of course does not work since this pull request.

Is there such documentation out there anywhere? That will be updated with the next nixos release? I cannot spend hours rewriting my system configurations on every upgrade, without having documentation to help me do it...
