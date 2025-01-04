From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace darwin.apple_sdk_11_0.stdenv with stdenv on darwin
Date: Sat, 04 Jan 2025 02:33:50 +0000
Message-ID: <370661.c2570014431@nixpkgs.nixlore.dev>
In-Reply-To: <370661@nixpkgs.nixlore.dev>
References: <370661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370661#issuecomment-2570014431
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would something like this help? Though it looks terrible...

```nix
{
  stdenv = lib.warn "qt6Packages.stdenv is deprecated. Use stdenv instead." stdenv;
}
// makeScopeWithSplicing' {
  ...
}
```
