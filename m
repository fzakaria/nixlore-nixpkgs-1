From: "TheButlah" <TheButlah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mixxx: build fails on aarch64-linux
Date: Sat, 05 Jul 2025 18:09:06 +0000
Message-ID: <422551.c3039514222@nixpkgs.nixlore.dev>
In-Reply-To: <422551@nixpkgs.nixlore.dev>
References: <422551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422551#issuecomment-3039514222
X-GitHub-Login: TheButlah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I was able to fix by doing:
```
self: super: {
  libdjinterop = super.libdjinterop.overrideAttrs (oldAttrs: rec {
    cmakeFlags = (oldAttrs.cmakeFlags or [ ]) ++ [
      "-DCMAKE_C_FLAGS=-Wno-error=stringop-overflow"
      "-DCMAKE_CXX_FLAGS=-Wno-error=stringop-overflow"
    ];
  });
}
```
as an overlay.
