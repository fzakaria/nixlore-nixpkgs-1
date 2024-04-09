From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: make getOutput work again
Date: Tue, 09 Apr 2024 17:13:22 +0000
Message-ID: <301180.c2045717253@nixpkgs.nixlore.dev>
In-Reply-To: <301180@nixpkgs.nixlore.dev>
References: <301180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301180#issuecomment-2045717253
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      Correct -- that's the exact reason that I had to specify that flag as false.

There's a reference `bin -> dev`, at least because of `bin/nvcc.profile` referring to `$dev/include`. We could make a separate [`outputInclude`](https://github.com/NixOS/nixpkgs/blob/2920b6fc16a9ed5d51429e94238b28306ceda79e/pkgs/build-support/setup-hooks/multiple-outputs.sh#L52), but I'm afraid if we edit https://github.com/NixOS/nixpkgs/blob/97d675f41172e88f1339513eaff0b84f996e6230/pkgs/development/cuda-modules/generic-builders/manifest.nix#L82-L90 ...we'd might have to edit the manifests 😩
