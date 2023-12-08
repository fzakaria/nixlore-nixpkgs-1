From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mission-center: 0.3.3 -> 0.4.1
Date: Fri, 08 Dec 2023 13:05:09 +0000
Message-ID: <272899.c1847136094@nixpkgs.nixlore.dev>
In-Reply-To: <272899@nixpkgs.nixlore.dev>
References: <272899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272899#issuecomment-1847136094
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [this commit](https://gitlab.com/mission-center-devs/mission-center/-/commit/22018c823f40845e1081172f84cbe524fae5b79b) they changed the way they were accessing libGL.
Hence I removed the [inline patching](https://github.com/NixOS/nixpkgs/pull/272899/files#diff-fae1573573a7335447ad23a3de60070fe61024bc57067ccb4a69e64ad1d5d1eeL107-L109) that I has previously.
However, I now get the following error at runtime:
```
thread 'main' panicked at /build/source/build/src/debug/build/gl-5806efe42352f33e/out/bindings.rs:20624:13:
gl function was not loaded
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

`libgl` is actually in `buildInputs` but it seems that the application cannot find it at runtime.
Any idea on how to get around this ?
