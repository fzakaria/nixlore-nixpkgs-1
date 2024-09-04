From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: don't propagate numpy_1 if also numpy_2 is supported
Date: Wed, 04 Sep 2024 22:35:53 +0000
Message-ID: <338334.c2330268930@nixpkgs.nixlore.dev>
In-Reply-To: <338334@nixpkgs.nixlore.dev>
References: <338334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338334#issuecomment-2330268930
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm against moving numpy to buildInputs because I think that the lack of propagation of numpy greatly impacts downstream packages.

Another thing I can try to do, is iterate (with `git grep`) all the _direct_ dependent packages of `h5py`, `pythran`, `scipy`, `matplotlib` & `contourpy` and make sure that they get a `numpy` from other dependencies and if not, I'll add it myself.
