From: "robgssp" <robgssp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbclPackages.cl-autowrap: compile cl-autowrap/libffi
Date: Mon, 24 Jun 2024 01:16:48 +0000
Message-ID: <278663.c2185413704@nixpkgs.nixlore.dev>
In-Reply-To: <278663@nixpkgs.nixlore.dev>
References: <278663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278663#issuecomment-2185413704
X-GitHub-Login: robgssp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure does! Declaring a `propagatedBuildInput` works, better would be substituting the default `autowrap:*c2ffi-program*` with a static path, but nix's asdf build process makes that weirdly tricky. Substituting in `postConfigurePhase` does not have the desired effect since the build ends up referring to an external source derivation instead. I'll poke at it more later.
