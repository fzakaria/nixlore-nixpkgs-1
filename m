From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytestCheckHook: reference to installed site packgaes by default
Date: Wed, 18 Jun 2025 10:33:09 +0000
Message-ID: <417079.c2983652834@nixpkgs.nixlore.dev>
In-Reply-To: <417079@nixpkgs.nixlore.dev>
References: <417079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417079#issuecomment-2983652834
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After quite a few settings and StackOverflow searching, I found that:
1. When importing a module `foo`, Python found each directory listed in `sys.path` and import from the first occurrence of `foo`.
2. `$out/@pythonSitePackages@` has already be prepended to `PYTHONPATH` by some other phases, so the change in this PR doesn't help.
3. An empty string inside `sys.path` means the current directory.
4. As a standard Python behaviour, the empty string will always be prepended when the `python` command is run directly. This includes `python -m foo`.

That's probably why the original issue proposes running `pytest` directly.

Here is the SO article that helps the most during the search: https://stackoverflow.com/questions/49418555/does-import-look-in-the-current-working-directory-before-the-path-or-the-path-t#50168627
