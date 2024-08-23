From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eintopf: fix frontend build
Date: Fri, 23 Aug 2024 15:21:29 +0000
Message-ID: <335926.c2307310082@nixpkgs.nixlore.dev>
In-Reply-To: <335926@nixpkgs.nixlore.dev>
References: <335926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335926#issuecomment-2307310082
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like `eintopf.info/web` is either flaky or there is something else wrong on `aarch64-linux` https://logs.ofborg.org/?attempt_id=660d86ed-8ae6-4378-ae26-4e23e8d3414e&key=nixos%2Fnixpkgs.335926
>
> ```
> 2024/08/19 23:48:09 requestID=%!s(<nil>) error=event not found: id=12345
> 2024/08/19 23:48:22 requestID=%!s(<nil>) error=group not found: id=12345
> 2024/08/19 23:48:23 requestID=%!s(<nil>) error=place not found: id=12345
> --- FAIL: TestPlacePage (0.81s)
>     --- FAIL: TestPlacePage/FutureEvents (0.00s)
>         router_test.go:65: search: cannot open index, metadata missing
> 2024/08/19 23:48:25 requestID=%!s(<nil>) error=/foo.txt not found
> 2024/08/19 23:48:26 requestID=%!s(<nil>) error=/fooo not found
> 2024/08/19 23:48:26 requestID=%!s(<nil>) error=/../about.go not found
> 2024/08/19 23:48:28 requestID=%!s(<nil>) error=/../bar not found
> 2024/08/19 23:48:28 requestID=%!s(<nil>) error=/foobar not found
> FAIL
> FAIL    eintopf.info/web        21.190s
> FAIL
> error: builder for '/nix/store/g1sa9hy1hvlfc3flxx7pabriiwa4mkm4-eintopf-0.13.16.drv' failed with exit code 1;
> ```
should we disable checks on aarch64 for now?
