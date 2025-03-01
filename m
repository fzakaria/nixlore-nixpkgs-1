From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.python312Packages.pygobject3
Date: Sat, 01 Mar 2025 02:00:03 +0000
Message-ID: <378447.c2691838003@nixpkgs.nixlore.dev>
In-Reply-To: <378447@nixpkgs.nixlore.dev>
References: <378447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378447#issuecomment-2691838003
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have figured out that this is because of the `$out/lib/python3.12/site-packages/gi/_gi.cpython-312-aarch64-linux-gnu.so` file is mentioning these files:
```
/nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/include/python3.12/cpython/tupleobject.h
/nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/include/python3.12/cpython/listobject.h
/nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9/include/python3.12/object.h
```

In `object.h`, `Py_DECREF` may use `__FILE__` which is causing the binary to reference the path.
