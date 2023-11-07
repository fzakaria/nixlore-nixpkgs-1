From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.deal: Fix checkPhase error
Date: Tue, 07 Nov 2023 12:39:45 +0000
Message-ID: <266047.c1798422293@nixpkgs.nixlore.dev>
In-Reply-To: <266047@nixpkgs.nixlore.dev>
References: <266047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266047#issuecomment-1798422293
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your PR!
I am not sure about adding subversions of python Packages as top-level variants, only to make this work.

What happens if further packages inside an python `dev` environment or subsequent downstream packages rely on `typeguard` but `typeguard3` (which is the same python name) is there? Or one package imports `typeguard` and `deal` imports `typeguard3`? 

It is a known problem with Python Packages inside Nixpkgs. If this is a leaflet python Program (e.g. `pgadmin`) then you could inline the overrides. But with `deal` (which usually works with other python programs inside a python environment), this will lead to chaos.

I suggest communicating with upstream about typeguard and wait for an upstream fix and mark this package as broken until a fix is released.
