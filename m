From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInLinuxVM: fix `createEmptyImage`/`preVM` case
Date: Sun, 24 Nov 2024 13:19:00 +0000
Message-ID: <358705.r2456710547@nixpkgs.nixlore.dev>
In-Reply-To: <358705@nixpkgs.nixlore.dev>
References: <358705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358705#pullrequestreview-2456710547
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I can confirm this fixes it, however not directly for the reason we assumed ($out). Consider this:

```
nix-build -E 'with import ./. {}; vmTools.runInLinuxVM (hello.overrideAttrs { __structuredAttrs = false; preVM = "exit 1"; })'
```

This is without structuredAttrs and will fail as expected.

But, before this PR:

```
nix-build -E 'with import ./. {}; vmTools.runInLinuxVM (hello.overrideAttrs { __structuredAttrs = true; preVM = "exit 1"; })'
```

The same with structuredAttrs will not fail - because `$preVM` is not even set. Thus, it will just happily proceed.

After this PR, this will fail as expected.

Thus, you might want to adjust the commit message slightly.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
