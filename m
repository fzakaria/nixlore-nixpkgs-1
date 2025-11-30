From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable LIBCLANG_BUILD_STATIC
Date: Sun, 30 Nov 2025 19:31:08 +0000
Message-ID: <316578.c3593180275@nixpkgs.nixlore.dev>
In-Reply-To: <316578@nixpkgs.nixlore.dev>
References: <316578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316578#issuecomment-3593180275
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone wondering how to do this, I've done this locally just by adding a pretty small override:

```
            libclangStatic = pkgs.pkgsMusl.llvmPackages_14.libclang.overrideAttrs (oldAttrs: {
              cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [ "-DLIBCLANG_BUILD_STATIC=ON" ];
            });
```

Disclaimer: I understand that doing this "nicely" is probably much more involved than adding a check for if we're static or not. But, this should work for anyone trying to build a libclang.a and not caring too much about anything else that gets built or where things go.
