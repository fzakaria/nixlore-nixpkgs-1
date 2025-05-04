From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.twscrape: init at 0.17.0
Date: Sun, 04 May 2025 13:43:44 +0000
Message-ID: <404120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404120
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vladkens/twscrape/releases/tag/v0.17.0

Also manually tested with a simple script

Show
```python
import asyncio

import twscrape


async def main():
    client = twscrape.API()
    await client.pool.add_account(
        username='Unknown',
        password='******',
        email='*****',
        email_password='******',
    )
    await client.pool.login_all()

    tweet = await client.tweet_details(twid=1918319917960462613)
    print(f'''URL: {tweet.url}
Date: {tweet.date}
User: {tweet.user.username}
Text: {tweet.rawContent}
    ''')

if __name__ == "__main__":
    asyncio.run(main())
```
```bash
nix-repl> let
          venv = pkgs.mkShell {
          buildInputs = [(pkgs.python313.withPackages(ps: [ps.twscrape]))];
          };
          in
          venv
«derivation /nix/store/3cdbscc9jgiqfahrzi5qlr45c3hc0x9s-nix-shell.drv»

› nix-shell /nix/store/3cdbscc9jgiqfahrzi5qlr45c3hc0x9s-nix-shell.drv                                                         
this derivation will be built:
  /nix/store/1wnv4c5vd9k5kfknlllxsi362bqdip7b-python3-3.13.2-env.drv
building '/nix/store/1wnv4c5vd9k5kfknlllxsi362bqdip7b-python3-3.13.2-env.drv'...
created 260 symlinks in user environment

[nix-shell:~/Documents/nixpkgs]$ python test.py 
2025-05-04 15:37:30.245 | INFO     | twscrape.db:migrate:96 - Running migration to v1
2025-05-04 15:37:30.263 | INFO     | twscrape.db:migrate:96 - Running migration to v2
2025-05-04 15:37:30.276 | INFO     | twscrape.db:migrate:96 - Running migration to v3
2025-05-04 15:37:30.285 | INFO     | twscrape.db:migrate:96 - Running migration to v4
2025-05-04 15:37:30.330 | INFO     | twscrape.accounts_pool:add_account:110 - Account Unknown added successfully (active=False)
2025-05-04 15:37:30.331 | INFO     | twscrape.accounts_pool:login_all:183 - [1/1] Logging in Unknown - *****
2025-05-04 15:37:32.091 | INFO     | twscrape.accounts_pool:login:158 - Logged in to Unknown successfully
URL: https://x.com/nixos_org/status/1918319917960462613
Date: 2025-05-02 15:01:23+00:00
User: nixos_org
Text: Only 10 days left to apply for Summer of Nix 2025!
Are you a student or early-career dev passionate about #OSS?
Join the program to work on real #FOSS projects, learn #Nix with experienced mentors, and connect with a global community.
Apply by May 12: https://t.co/hphJWobr97 https://t.co/O2IS1dpEc4
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404120
base-commit: 55ed4b144a308a2a39592b74333cf4376043767c
