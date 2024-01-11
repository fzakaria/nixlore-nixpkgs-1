From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tests.cuda` fails to evaluate: "Function called without required argument "backendStdenv"
Date: Thu, 11 Jan 2024 23:13:10 +0000
Message-ID: <280377.c1888114943@nixpkgs.nixlore.dev>
In-Reply-To: <280377@nixpkgs.nixlore.dev>
References: <280377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280377#issuecomment-1888114943
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, again, CC https://github.com/NixOS/nixpkgs/pull/279684 https://github.com/NixOS/nixpkgs/issues/279703 @NixOS/cuda-maintainers 


The immediate error is that this should be `cudaPackages_XX.callPackage`, not `pkgs.callPackage`. That said though, the samples are already part of the `cudaPackages` scope, e.g. `cudaPackages_11_8.cuda-library-samples`. As mentioned in the referenced issue, we should move them out of `pkgs/tests` bc right now `cudaPackages` weirdly depend on `pkgs/tests` and they shouldn't
