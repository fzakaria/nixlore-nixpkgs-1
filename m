From: "Landaman" <Landaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: bitwarden-cli
Date: Mon, 06 Jan 2025 23:00:19 +0000
Message-ID: <339576.c2574076670@nixpkgs.nixlore.dev>
In-Reply-To: <339576@nixpkgs.nixlore.dev>
References: <339576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339576#issuecomment-2574076670
X-GitHub-Login: Landaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone who gets stuck with an error similar to:
`error: implicit instantiation of undefined template 'std::char_traits<unsigned char>'`

This is caused by libcxx removing the std::char_traits template in v19 (default used by stdenv)

The simple fix is to create an overlay to use llvm 18 and cc 18:
`nixpkgs.overlays = [
            (final: prev: {
              bitwarden-cli = prev.bitwarden-cli.overrideAttrs (oldAttrs: {
                nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [ prev.llvmPackages_18.stdenv.cc ];
                stdenv = prev.llvmPackages_18.stdenv;
              });
            })
          ];`
