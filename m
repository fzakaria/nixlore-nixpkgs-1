From: "KireinaHoro" <KireinaHoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcWithPackages: check for existence of dylib dir before find
Date: Sun, 08 Jun 2025 11:30:31 +0000
Message-ID: <414242.c2953978498@nixpkgs.nixlore.dev>
In-Reply-To: <414242@nixpkgs.nixlore.dev>
References: <414242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414242#issuecomment-2953978498
X-GitHub-Login: KireinaHoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: Adding `grep -r pkgroot $packageConfDir/* | grep dynamic-library-dirs` before the for loop shows the many of them using pkgroot.

Would it make sense to just resolve`${pkgroot}` by finding the real path of `$packageConfDir/*`?  As I understand it some packages are emitting `${pkgroot}` instead of the correct absolute path, and just skipping them could still cause problems since they might have a `dylib`.

I'm not in front of a darwin machine, but should look roughly like:

```bash
           for pkgDir in $packageConfDir/*; do
             pkgRoot="$(realpath -- "$pkgDir")"
             d="$(grep -Poz "dynamic-library-dirs:\s*\K .+\n" "$pkgRoot"|awk '{print $2}'|sort -u)"
             ...
```
