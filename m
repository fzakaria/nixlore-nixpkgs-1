From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GraalVM Native Image is broken on Mac
Date: Sat, 26 Oct 2024 12:47:53 +0000
Message-ID: <350909.c2439571608@nixpkgs.nixlore.dev>
In-Reply-To: <350909@nixpkgs.nixlore.dev>
References: <350909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350909#issuecomment-2439571608
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone happens to come across this issue, this patch fixes it for me:

```nix
            (graalvm-ce.overrideDerivation (oldAttrs: {

              postInstall =
                let
                  darwinArgs = pkgs.lib.optionals stdenv.hostPlatform.isDarwin [
                    "-ENIX_BINTOOLS"
                    "-ENIX_CC"
                    "-ENIX_CFLAGS_COMPILE"
                    "-ENIX_LDFLAGS"
                    "-ENIX_CC_WRAPPER_TARGET_HOST_${pkgs.stdenv.cc.suffixSalt}"
                    "-ENIX_BINTOOLS_WRAPPER_TARGET_HOST_${pkgs.stdenv.cc.suffixSalt}"
                  ];

                  darwinFlags = (map (f: "--add-flags '${f}'") darwinArgs);
                in

                pkgs.lib.replaceStrings [ "/bin/native-image" ] [
                  "/bin/native-image ${toString (darwinFlags)}"
                ] oldAttrs.postInstall;
            }))

```

This can be easily converted into a patch for the formula itself, although I am frightened by the idea of opening a P/R into nixpkgs.
