From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Tue, 15 Apr 2025 10:30:48 +0000
Message-ID: <398653.c2804594973@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#issuecomment-2804594973
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The official pyopencl wheel for macos use a legacy opencl-header and icd-loader, the tests are done with pocl implemention.
See 
https://github.com/inducer/pyopencl/blob/main/scripts/build-ocl-macos.sh
https://github.com/inducer/pyopencl/blob/3ab65931fc186c4bef2c4167cc097eaeca99fd7a/pyproject.toml#L191
https://github.com/inducer/pyopencl/blob/3ab65931fc186c4bef2c4167cc097eaeca99fd7a/.github/workflows/ci.yml#L121

openCL implement provided by apple-sdk seems not compatible with pyopencl. I will holdback the last draft commit and still mark pyopencl broken on darwin platform
