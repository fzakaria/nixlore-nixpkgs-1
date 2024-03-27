From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: oatpp derivation appears to be incorrectly patched
Date: Wed, 27 Mar 2024 03:17:53 +0000
Message-ID: <299097.c2021849498@nixpkgs.nixlore.dev>
In-Reply-To: <299097@nixpkgs.nixlore.dev>
References: <299097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299097#issuecomment-2021849498
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that all that may be needed to fix this is to add

```nix
cmakeFlags = [ "-DOATPP_MODULE_LIBDIR=lib" ];
```

(or whatever the appropriate way is to append this to the default flags)

which appears to be working locally. I (and @endgame]) am not convinced that this is the appropriate fix, that the upstream package is doing something strange with the `DOATPP_MODULE_LIBDIR` variable, but this appears to be sufficient to get a working build.
