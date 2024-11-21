From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: fix `hasNoMaintainers` for missing `maintainers` attr
Date: Thu, 21 Nov 2024 10:55:01 +0000
Message-ID: <357674.c2490789763@nixpkgs.nixlore.dev>
In-Reply-To: <357674@nixpkgs.nixlore.dev>
References: <357674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357674#issuecomment-2490789763
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I assume length (attrs.meta.maintainers or [ ]) == 0 is probably bad for eval perf or something.

@emilazy in my (probably naive) testing with hyperfine, they're ~equivalent in terms of speed:

| Command | Mean [ms] | Min [ms] | Max [ms] | Relative |
|:---|---:|---:|---:|---:|
| `bash a.sh` | 16.6 ± 0.5 | 15.5 | 20.2 | 1.00 |
| `bash b.sh` | 16.7 ± 0.7 | 15.4 | 22.7 | 1.00 ± 0.05 |

Where:

### `a.sh`

```
#!/usr/bin/env bash
nix-instantiate --eval -E 'let attrs = { foo = "bar"; }; in !(attrs ? meta.maintainers) || builtins.length attrs.meta.maintainers == 0'
```

### `b.sh`

```
#!/usr/bin/env bash
nix-instantiate --eval -E 'let attrs = { foo = "bar"; }; in builtins.length (attrs.meta.maintainers or [ ]) == 0'
```

And the hyperfine invocation was

```
hyperfine --runs 1000 'bash a.sh' 'bash b.sh' --export-markdown out.md
```

hyperfine gave this warning though:

>   Warning: Statistical outliers were detected. Consider re-running this benchmark on a quiet system without any interferences from other programs. It might help to use the '--warmup' or '--prepare' options.
