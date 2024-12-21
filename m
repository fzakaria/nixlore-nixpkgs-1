From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replacing ofBorg with GitHub Actions
Date: Sat, 21 Dec 2024 14:35:39 +0000
Message-ID: <355847.c2558139110@nixpkgs.nixlore.dev>
In-Reply-To: <355847@nixpkgs.nixlore.dev>
References: <355847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355847#issuecomment-2558139110
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How reproducible is this? We could also try to increase swap if it happens rarely. But also I haven't seen this in a while. Is your pr maybe massively increasing regressing on memory usage?

Yes, it is my PR's fault, see: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2558137231

Looking at the "master" column in the table in that comment, and taking into account that we run 4 chunks in parallel in CI.. we could end up with a worst-case of ~ 18.5 GB of memory used, if we're unlucky to have chunks 2 and 4 be finished before any of 0, 1 and 3 are. We currently have pretty much exactly 18.5 GB available:

```
Available memory: 14405 MiB, free swap: 4095 MiB
```

So without major regressions like my PR, this should only be a problem **very** rarely. Of course, the memory usage can shift between chunks over time, so it could still become one.
