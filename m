From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clifm: 1.17 -> 1.18
Date: Sun, 24 Mar 2024 13:04:23 +0000
Message-ID: <298618.r1956547698@nixpkgs.nixlore.dev>
In-Reply-To: <298618@nixpkgs.nixlore.dev>
References: <298618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298618#pullrequestreview-1956547698
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please rewrite makeFlags as

```
makeFlags = [
  "PREFIX=${placeholder "out"}"
  "DATADIR=${placeholder "out"}/share"
];
```

since DESTDIR is not recommended for Nixpkgs.
