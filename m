From: "Kairixir" <Kairixir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 4.0.0 -> 4.0.2
Date: Tue, 18 Mar 2025 12:04:26 +0000
Message-ID: <390194.c2732975831@nixpkgs.nixlore.dev>
In-Reply-To: <390194@nixpkgs.nixlore.dev>
References: <390194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390194#issuecomment-2732975831
X-GitHub-Login: Kairixir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've created command to convert `sha256` hashes from `RELEASE.sha256sum` file in `spotube` releases to nix hash format. Sharing, because it might be useful (GNU sed required):

```bash
sed -ie 's/^[[:alnum:]]\+/echo `nix-hash --type sha256 --to-sri &`/;e' RELEASE.sha256sum
```
