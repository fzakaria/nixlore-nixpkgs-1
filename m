From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: catdvi
Date: Wed, 06 Dec 2023 05:13:59 +0000
Message-ID: <272384.c1842099336@nixpkgs.nixlore.dev>
In-Reply-To: <272384@nixpkgs.nixlore.dev>
References: <272384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272384#issuecomment-1842099336
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does
```console
nix run github:NixOS/nixpkgs/9559cea14a91ffa63f5f90d7719b2c56233517f2#catdvi
```
work for you?

maybe something like
```console
nix profile install --impure --expr 'with import <nixpkgs> {}; catdvi.overrideAttrs { postPatch = "sed -i \"s/^main()/int main()/\" configure"; }'
```
will work while the PR is waiting to merge.
