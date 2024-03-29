From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: setup hook to fix dylib references
Date: Fri, 29 Mar 2024 19:01:34 +0000
Message-ID: <299088.c2027622883@nixpkgs.nixlore.dev>
In-Reply-To: <299088@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088#issuecomment-2027622883
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it'd be worth me taking the existing fixDarwinDylibNames, this PR's darwin.fixDylibNames, merge them into a single `autoPatchMachoHook` and submitting that?

That's a definite yes for me. If it's too risky, we can get an `autoPatchMachoHook` merged in parallel with the existing `fixDarwinDylibNames`.

> (And would that name make sense for the first half of that... are .dylib files considered machO files?)

They are.

```
$ file /nix/store/c05vbvkjxarxkws9zkwrcwrzlsx9nd68-python3-3.11.8/lib/libpython3.11.dylib
/nix/store/c05vbvkjxarxkws9zkwrcwrzlsx9nd68-python3-3.11.8/lib/libpython3.11.dylib: Mach-O 64-bit dynamically linked shared library arm64
```
