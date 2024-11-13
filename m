From: "DD5HT" <DD5HT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lockfiles bloat the Nixpkgs tarball
Date: Wed, 13 Nov 2024 10:28:32 +0000
Message-ID: <327064.c2473114406@nixpkgs.nixlore.dev>
In-Reply-To: <327064@nixpkgs.nixlore.dev>
References: <327064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327064#issuecomment-2473114406
X-GitHub-Login: DD5HT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering if switching the compression algorithm may be worth it.

I did some measurements myself on commit `fa06fc60` and it looks like that zstd can already provide ~10% smaller files. Maybe it's worth looking into that.

**zstd -19**

```
Cargo.lock 6413105
composer.lock 137284
package-lock.json 1056106
yarn.nix 38849
yarn.lock 463078
gemset.nix 260515
Gemfile.lock 85488
```

**gzip -9**
```

Cargo.lock 7482267
composer.lock 158142
package-lock.json 1251946
yarn.nix 41731
yarn.lock 498772
gemset.nix 272307
Gemfile.lock 88855
```
