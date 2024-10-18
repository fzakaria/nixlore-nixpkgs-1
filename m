From: "westernmagic" <westernmagic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: citrix_workspace
Date: Fri, 18 Oct 2024 09:32:13 +0000
Message-ID: <348868.c2421968902@nixpkgs.nixlore.dev>
In-Reply-To: <348868@nixpkgs.nixlore.dev>
References: <348868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348868#issuecomment-2421968902
X-GitHub-Login: westernmagic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `-DBUILD_SHARED_LIBS=ON` to `libogg`'s `cmakeFlags` fixes things (by making the `.so` libs build again.

This should probably be fixed in `libogg` - do you agree @ehmry? 

Here is an overlay that makes things compile again:
```
final: prev: {
  # https://github.com/NixOS/nixpkgs/issues/348868
  citrix_workspace = prev.citrix_workspace.override {
    libvorbis = final.libvorbis.override {
      libogg = final.libogg.overrideAttrs (prevAttrs: {
        cmakeFlags = (if prevAttrs ? cmakeFlags then prevAttrs.cmakeFlags else []) ++ [
          (final.lib.cmakeBool "BUILD_SHARED_LIBS" true)
        ];
      });
    };
  };
}
```
