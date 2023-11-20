From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deltachat-desktop: 1.41.1 -> 1.41.2
Date: Mon, 20 Nov 2023 13:07:10 +0000
Message-ID: <267870.c1819032158@nixpkgs.nixlore.dev>
In-Reply-To: <267870@nixpkgs.nixlore.dev>
References: <267870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267870#issuecomment-1819032158
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated the build failure of the Python bindings:
```
FileNotFoundError: [Errno 2] No such file or directory: b'/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libdeltachat-1.121.0/include/deltachat.h'
```
This path is returned by https://github.com/deltachat/deltachat-core-rust/blob/40dea771cc4d97d48949a6ececd7ef2be238b3cf/deltachat-ffi/deltachat.h#L7291.
Since the same happens on master I'll try to bisect the failure.
