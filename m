From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hiprt: init at 2.5.a21e075.3
Date: Thu, 05 Jun 2025 18:56:35 +0000
Message-ID: <411736.c2945714302@nixpkgs.nixlore.dev>
In-Reply-To: <411736@nixpkgs.nixlore.dev>
References: <411736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411736#issuecomment-2945714302
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it's probably better not to hardcode that filename in the install command in postInstall, since if we move to rocm 6.4.0, then this will start failing without anything having changed with hiprt itself. Also I think you should add a command to symlink libhiprt0200564.so as libhiprt64.so (probably also taking care to futureproof it so that renaming step doesn't need to be updated everytime they end up changing whatever "02005" signifies in that filename. 

Sure 👍
Do you think a simple wildcard like this is enough?
```
    ln -sr $out/lib/libhiprt*64.so $out/lib/libhiprt64.so
    install -v -Dm644 ../scripts/bitcodes/hiprt*_amd_lib_linux.bc $out/lib/
```

>Also I think you should put rocmPackages.clr in buildInputs, then you can remove the HIP_PATH cmake flag, since it'll pick it up automatically from the environment variable that rocmPackages.clr exports

I removed the HIP_PATH while keeping `clr` in nativeBuildInputs and it still worked. 🤔
