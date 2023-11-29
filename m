From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pywalfox-native: init at 2.7.4
Date: Wed, 29 Nov 2023 22:21:06 +0000
Message-ID: <271023.rc1409933806@nixpkgs.nixlore.dev>
In-Reply-To: <271023.rc1409925000@nixpkgs.nixlore.dev>
References: <271023@nixpkgs.nixlore.dev> <271023.rc1409925000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271023#discussion_r1409933806
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywalfox/default.nix b/pkgs/development/python-modules/pywalfox/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {

Yes, you are correct. To be fair I wasn't and I still am not sure about moving it out of the python module namespace due to the naming of the packages by the author. What I mean by that is that

- the python name for the native messenger is `pywalfox`
- which is also the official name for the firefox addon

And since the nixpkgs naming convention is to keep the pypi/python package name I thought that atleast keeping it in the python namespace makes it clear that **this is the native messaging host**.

However, one counterargument might be that the probability of Pywalfox (the ff/thun/ addon) being in nixpkgs is low since most of the people using it get it via home-manager and nur....

If you think it's the correct choice I'll move it ofc :+1:
