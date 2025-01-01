From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.triton: fix torch.compile
Date: Wed, 01 Jan 2025 17:52:40 +0000
Message-ID: <369495.c2567094111@nixpkgs.nixlore.dev>
In-Reply-To: <369495@nixpkgs.nixlore.dev>
References: <369495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369495#issuecomment-2567094111
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Shouldn't the .so path just be patched in?
> 
> `libcuda.so` is provided by the driver and the location is dependent on the host OS. I could patch the file so it always considers the location NixOS makes the library available, but that won't help non-NixOS systems.

We want it to first try `${addDriverRunpath.driverLink}/lib/libcuda.so` and then fallback to `dlopen("libcuda.so")` which in turn respects `LD_LIBRARY_PATH`
