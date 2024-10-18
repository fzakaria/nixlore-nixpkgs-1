From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pyreqwest-impersonate
Date: Fri, 18 Oct 2024 19:46:16 +0000
Message-ID: <349432.c2423129494@nixpkgs.nixlore.dev>
In-Reply-To: <349432@nixpkgs.nixlore.dev>
References: <349432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349432#issuecomment-2423129494
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

at the moment i just manually patch in the required rpath/needed:

```
${final.patchelf}/bin/patchelf --add-rpath ${final.gcc-unwrapped.lib}/lib --add-needed libstdc++.so.6 $out/lib/python3.12/site-packages/pyreqwest_impersonate/pyreqwest_impersonate.cpython-312-x86_64-linux-gnu.so
```

it's very hacky but it works. i don't quite know how to make `autoPatchelfHook` add `libstdc++`. maybe there's a more idiomatic way of doing this but idk.
