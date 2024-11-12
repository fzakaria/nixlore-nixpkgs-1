From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.nsight_systems: fix autoPatchelf errors (and more)
Date: Tue, 12 Nov 2024 21:27:26 +0000
Message-ID: <355470.c2471618878@nixpkgs.nixlore.dev>
In-Reply-To: <355470@nixpkgs.nixlore.dev>
References: <355470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355470#issuecomment-2471618878
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last force-push incorporates parts of @mcwitt's PR that are still relevant, but do expect more errors because there's still dozens of needlessly vendored libraries which trigger conflicts. I'd suggest we remove `bin/nsys-ui` and the `nsight-systems/*/*/nsys-ui` bash scripts altogether and use `makeWrapper` with `nsight-systems/*/*/nsys-ui.bin` directly if anyone's willing to spend time on this

https://gist.github.com/SomeoneSerge/c6d81b326f0c8ba5f65d2a93e823ecbb
