From: "aware70" <aware70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercell-wx: init at 0.4.8
Date: Sun, 27 Oct 2024 22:09:00 +0000
Message-ID: <316266.rc1818192331@nixpkgs.nixlore.dev>
In-Reply-To: <316266.rc1818016899@nixpkgs.nixlore.dev>
References: <316266@nixpkgs.nixlore.dev> <316266.rc1818016899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316266#discussion_r1818192331
X-GitHub-Login: aware70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/meteorology/supercell-wx/patches/use-find-package.patch b/pkgs/applications/science/meteorology/supercell-wx/patches/use-find-package.patch
> @@ -0,0 +1,129 @@
> [...]
> ++find_package(Boost REQUIRED COMPONENTS iostreams)
> ++find_package(BZip2)
> + find_package(cpr)
> + find_package(LibXml2)
> + find_package(re2)
> + find_package(spdlog)
> ++find_package(date)
> ++find_package(OpenSSL COMPONENTS Crypto)

It doesn't - most of these are represented in the [conanfile](https://github.com/dpaulat/supercell-wx/blob/v0.4.4-release/conanfile.py). `BZip2` is acknowledged [here](https://github.com/dpaulat/supercell-wx/blob/v0.4.4-release/ACKNOWLEDGEMENTS.md?plain=1) but not explicitly tracked.

I bypassed the conanfile to bring in all the dependencies I could from Nix, and left alone some of the larger vendored dependencies (like `maplibre-native-qt`). Some of these might be here to fix linker errors for that.

The explicit link against `OpenSSL::Crypto` was to fix a linker error, but I could see that being a case of one of the Nix dependencies needing an `withOpenSSL = true` override somewhere.
