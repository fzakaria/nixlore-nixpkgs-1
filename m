From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdq: 0.5.0 -> 0.6.1
Date: Thu, 24 Apr 2025 04:12:44 +0000
Message-ID: <401314.c2826323362@nixpkgs.nixlore.dev>
In-Reply-To: <401314@nixpkgs.nixlore.dev>
References: <401314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401314#issuecomment-2826323362
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

All good! Tested manually with the following commands on `aarch64-darwin`:
```console
$ nix-build --option sandbox relaxed -A mdq https://github.com/r-ryantm/nixpkgs/archive/803e2ac34ad62eed67a02fd48c3d3e7057f050cb.tar.gz
/nix/store/j8hpbdpq5q0gc24x43yimffaxcr8xbnk-mdq-0.6.1
$ curl -O https://raw.githubusercontent.com/yshavit/mdq/refs/heads/main/examples/hello.md
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1730  100  1730    0     0   3890      0 --:--:-- --:--:-- --:--:--  3887
$ ./result/bin/mdq --version
mdq 0.6.1
$ cat hello.md | ./result/bin/mdq '# Hello there'
## Hello there

In fact, I'm doing very well!
This line isn't a new paragraph, just some
wrapping that mdq should unwrap.

### Sub-section with link

This is [my referenced link][a1].

[a1]: https://example.com/reference
```
