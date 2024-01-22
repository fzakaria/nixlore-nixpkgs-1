From: "netthier" <netthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kluctl: 2.22.1 -> 2.23.3
Date: Mon, 22 Jan 2024 11:08:30 +0000
Message-ID: <282750.c1903775753@nixpkgs.nixlore.dev>
In-Reply-To: <282750@nixpkgs.nixlore.dev>
References: <282750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282750#issuecomment-1903775753
X-GitHub-Login: netthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update is defective due to embedded binaries now using glibc, requiring them to be patched.
```
➜  nixpkgs git:(b6825a7a7c2c) nix-build -A kluctl
/nix/store/an8z7sfi5ynhsrkwav95m99h6jnydz6d-kluctl-2.23.3
➜  nixpkgs git:(b6825a7a7c2c) ./result/bin/kluctl deploy
ⓘ Could not start dynamically linked executable: /home/nett/.cache/kluctl/go-embed-jinja2/kluctl-python-02f3bda3795bae85/bin/python3Could not start dynamically linked executable: /home/nett/.cache/kluctl/go-embed-jinja2/kluctl-python-02f3bda3795bae85/bin/python3Could not start dynamically linked executable: /home/nett/.cache/kluctl/go-embed-jinja2/kluctl-python-02f3bda3795bae85/bin/python3
ⓘ NixOS cannot run dynamically linked executables intended for generic
ⓘ linux environments out of the box. For more information, see:
ⓘ https://nix.dev/permalink/stub-ld
ⓘ NixOS cannot run dynamically linked executables intended for generic
ⓘ linux environments out of the box. For more information, see:
ⓘ https://nix.dev/permalink/stub-ld
ⓘ NixOS cannot run dynamically linked executables intended for generic
ⓘ linux environments out of the box. For more information, see:
ⓘ https://nix.dev/permalink/stub-ld
ⓘ Could not start dynamically linked executable: /home/nett/.cache/kluctl/go-embed-jinja2/kluctl-python-02f3bda3795bae85/bin/python3
ⓘ NixOS cannot run dynamically linked executables intended for generic
ⓘ linux environments out of the box. For more information, see:
ⓘ https://nix.dev/permalink/stub-ld
✗ failed to initialize renderer: write |1: broken pipe
```
I have a draft PR for doing this here: https://github.com/NixOS/nixpkgs/pull/280260, though I haven't had the time for it lately.
