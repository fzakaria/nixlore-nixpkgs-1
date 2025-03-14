From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-container-registry: fix s3 test
Date: Fri, 14 Mar 2025 19:55:25 +0000
Message-ID: <389808.c2725624187@nixpkgs.nixlore.dev>
In-Reply-To: <389808@nixpkgs.nixlore.dev>
References: <389808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389808#issuecomment-2725624187
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can't we use `checkFlags`?
> 
> To the best of my knowledge, it's not possible to skip a single test from cli in go (see https://pkg.go.dev/testing#hdr-Skipping). We _could_ change our test run to include all the test suites except those that we don't want, but that seems super error-prone and a lot of work.

Try this:
```
  checkFlags = [
    "-skip TestHTTPChecker|TestS3DriverPathStyle"
  ];
```

Ref: https://pkg.go.dev/cmd/go/internal/test
