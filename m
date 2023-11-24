From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Fri, 24 Nov 2023 11:48:28 +0000
Message-ID: <267247.c1825560877@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1825560877
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the full CMake log. I also tried with `--trace-expand` added to the CMake flags. It results in a lot of noise but not much more information (we just see which CMake line is executed, but there's no like compiler errors or missing library file).

[cmake.log](https://github.com/NixOS/nixpkgs/files/13458615/cmake.log)

I also attached the environment (serialized with `export -p`), and with new lines added to `cmakeFlags` just to make the diff nicer to read, between the `nix build` environment that **fails** and the `nix develop` environment that **succeeds**.

[nixbuild.env.log](https://github.com/NixOS/nixpkgs/files/13458644/nixbuild.env.log)

[nixdevelop.env.log](https://github.com/NixOS/nixpkgs/files/13458646/nixdevelop.env.log)

As mentioned above, I tried to use the exact exported `cmakeFlags` from the `build` environment in the `develop` environment, and the build still succeeds in the `develop` environment, so it seems there's more to it than just the difference in `cmakeFlags`. Of course one is sandboxed and not the other, so there might be many other differences, but here I don't really know what to do to go further.

Beside trying to `strace` everything and see in this sea of verbose logs if there's a failure in the sandboxed `build` environment that looks suspicious?
