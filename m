From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pytestCheckHook: prioritise installed modules over source ones in the build directory
Date: Wed, 18 Jun 2025 16:26:12 +0000
Message-ID: <417836.c2984919842@nixpkgs.nixlore.dev>
In-Reply-To: <417836@nixpkgs.nixlore.dev>
References: <417836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417836#issuecomment-2984919842
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tested on the `master` branch by overriding the `dtw-python` minus the `cd $out` workaround to use the changed `pytestCheckHook` on x86_64-linux NixOS.
> 
> Could you please also perform a few tests of packages that don't use `cd $out`? Just to make sure we are not breaking these...

`pytest.tests` contains one of them. I'll test some others.

@ofborg build python3Packages.pip
@pfborg build python3Packages.build
@ofborg build python3Packages.hatchling
@ofborg build python3Packages.uv
@ofborg build python3Packages.six
@ofborg build python3Packages.numpy
