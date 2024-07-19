From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.thrift: Fix python 3.12 support
Date: Fri, 19 Jul 2024 11:03:53 +0000
Message-ID: <328246.c2238910107@nixpkgs.nixlore.dev>
In-Reply-To: <328246@nixpkgs.nixlore.dev>
References: <328246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328246#issuecomment-2238910107
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also consider to fix setuptools to behave as expected by adding the following lines to setuptools:
```
postInstall = ''
  ln -s $out/${python.sitePackages}/setuptools/_distutils  $out/${python.sitePackages}/distutils
 '';
```
But will give mass rebuild, but solve build problems for other python packages and avoid problems/confusion. 

Will make a PR, that can be evaluated.
