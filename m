From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: auto-patchelf: doesn't use existing RPATHs from executables
Date: Tue, 25 Mar 2025 01:54:03 +0000
Message-ID: <392940.c2749839380@nixpkgs.nixlore.dev>
In-Reply-To: <392940@nixpkgs.nixlore.dev>
References: <392940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392940#issuecomment-2749839380
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that changing the file extension in the test script causes it to work:

```
$ nix build --impure --expr 'with import ./. {}; stdenvNoCC.mkDerivation { name = "test"; nativeBuildInputs = [ autoPatchelfHook ]; unpackPhase = ":"; installPhase = "install -Dm 755 ${perl}/bin/perl $out/bin/perl.so"; }'
```
