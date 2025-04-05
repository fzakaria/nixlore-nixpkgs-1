From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdq: 0.3.1 -> 0.5.0
Date: Sat, 05 Apr 2025 13:29:11 +0000
Message-ID: <396320.c2780724962@nixpkgs.nixlore.dev>
In-Reply-To: <396320@nixpkgs.nixlore.dev>
References: <396320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396320#issuecomment-2780724962
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-merge-bot merge

All good! Tested manually with the following commands:
```sh
$ nix-build --option sandbox relaxed -A mdq https://github.com/r-ryantm/nixpkgs/archive/7756818e7fdcefa61fbd9b1c37423461920d5c8b.tar.gz
/nix/store/ihwaay0x4jshvy5624grgam56h2d9qg9-mdq-0.5.0
$ curl -O https://raw.githubusercontent.com/yshavit/mdq/refs/heads/main/examples/hello.md
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  1730  100  1730    0     0   7553      0 --:--:-- --:--:-- --:--:--  7587
$ ./result/bin/mdq --version
mdq 0.5.0
$ cat hello.md | ./result/bin/mdq '# Hello there'
## Hello there

In fact, I'm doing very well!
This line isn't a new paragraph, just some
wrapping that mdq should unwrap.

### Sub-section with link

This is [my referenced link][a1].

[a1]: https://example.com/reference
```
