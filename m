From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfaketime: 0.9.11 (linux), 0.9.10 (darwin) -> 0.9.12
Date: Mon, 09 Jun 2025 18:13:14 +0000
Message-ID: <414782.c2956562842@nixpkgs.nixlore.dev>
In-Reply-To: <414782@nixpkgs.nixlore.dev>
References: <414782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414782#issuecomment-2956562842
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is truly a fun one.

```
$ FAKETIME="@1980-01-01 00:00:00 x0.001" DYLD_INSERT_LIBRARIES=result/lib/faketime/libfaketime.1.dylib date
Tue Jan  1 00:00:00 HKT 1980

$ result/bin/faketime -f '@1980-01-01 00:00:00 x0.001' date
zsh: killed     result/bin/faketime -f '@1980-01-01 00:00:00 x0.001' date

$ result/bin/faketime
zsh: killed     result/bin/faketime
```

I thought by fixed the shared library then the wrapper should totally work, and big nope, I am too naive.
