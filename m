From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Wed, 24 Jan 2024 18:06:23 +0000
Message-ID: <282184.c1908663514@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1908663514
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess one then has to pass it (jaxlib-bin specifically) cudaPackages_12.

I am trying adding an overlay like this:

```nix
final: prev: {
  cudaPackagesGoogle = prev.cudaPackages_12;
}
```

Seems that `jaxlib-bin` is now working. I am not sure whether this will have bad implications though.

> They probably wanted to defer loading or something

Yeah they might have some reason to defer it.
