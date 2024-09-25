From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `luarocks-packages-updater` script is flaky
Date: Wed, 25 Sep 2024 11:42:11 +0000
Message-ID: <339236.c2373846821@nixpkgs.nixlore.dev>
In-Reply-To: <339236@nixpkgs.nixlore.dev>
References: <339236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339236#issuecomment-2373846821
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix flake prefetch 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz' -vvvv
performing daemon worker op: 11
acquiring write lock on '/nix/var/nix/temproots/2691282'
performing daemon worker op: 1
performing daemon worker op: 11
performing daemon worker op: 12
looked up 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz' -> 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz'
did not find cache entry for 'tarball:{"url":"https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz"}'
unpacking 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz' into the Git cache...
downloading 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz'...
starting download of https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz
finished download of 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz'; curl status = 60, HTTP status = 0, body = 0 bytes, duration = 0.47 s
warning: error: unable to download 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz': SSL peer certificate or SSH remote key was not OK (60); retrying in 283 ms
starting download of https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz
finished download of 'https://www.inf.puc-rio.br/~roberto/lpeg/lpeg-1.1.0.tar.gz'; curl status = 60, HTTP status = 0, body = 0 bytes, duration = 1.22 s
```
and `man curl` says `60     Peer certificate cannot be authenticated with known CA certificates.`. I cant look at it right now but either we have outdated list of CA or the website is using some "not" traditional CA
