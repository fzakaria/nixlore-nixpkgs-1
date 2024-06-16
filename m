From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: big opengl cleanups
Date: Sun, 16 Jun 2024 11:41:53 +0000
Message-ID: <320228.c2171463303@nixpkgs.nixlore.dev>
In-Reply-To: <320228@nixpkgs.nixlore.dev>
References: <320228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320228#issuecomment-2171463303
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure that "graphics" is a good name in this case.
Consider that hardware.opengl.extraPackages is currently also used by: [opencl](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/configuration/gpu-accel.chapter.md#intel-sec-gpu-accel-opencl-intel) and level-zero.
I believe that putting compute only APIs in a "graphics" namespace causes unnecessary confusion, the previous naming, hardware.drivers seemed more appropriate in this case: https://github.com/NixOS/nixpkgs/pull/158079
