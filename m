From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elvis: unbreak
Date: Sat, 19 Apr 2025 15:05:04 +0000
Message-ID: <392102.c2816742843@nixpkgs.nixlore.dev>
In-Reply-To: <392102@nixpkgs.nixlore.dev>
References: <392102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392102#issuecomment-2816742843
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i was right, even with 

```nix
  # linux pkgsLLVM.elvis builds fine
  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
    NIX_CFLAGS_COMPILE = lib.concatStringsSep " " [
      "-std=c11"
      "-Wno-error=implicit-function-declaration"
      "-Wno-error=implicit-int"
      # shush
      "-Wno-deprecated-non-prototype"
      "-Wno-pointer-to-int-cast"
    ];
  };
```

i still get https://gist.github.com/pbsds/3d44d6d151584f2abe899fd1d165c31e, i don't know darwin that well so i'll leave it for those interested in darwin to figure it out
