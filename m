From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug: gpustat executate failure
Date: Tue, 14 Jan 2025 17:07:59 +0000
Message-ID: <322629.c2590591991@nixpkgs.nixlore.dev>
In-Reply-To: <322629@nixpkgs.nixlore.dev>
References: <322629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322629#issuecomment-2590591991
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arduano are you saying that `gpustat` should panic if `services.xserver.videoDrivers = ["nvidia"];` is not enabled?

I wonder if we could make:

```shell
$ gpustat 
thread 'main' panicked at src/data/mod.rs:17:33:
called `Result::unwrap()` on an `Err` value: LibloadingError(DlOpen { desc: "libnvidia-ml.so: cannot open shared object file: No such file or directory" })
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

A better user experience, e.g. either by failing package activation or by patching to display a useful error.
