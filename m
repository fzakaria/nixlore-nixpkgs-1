From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Address huge size of nixpkgs repo & `.git/` & how to offset that
Date: Tue, 08 Jul 2025 03:08:36 +0000
Message-ID: <423262.c3047206216@nixpkgs.nixlore.dev>
In-Reply-To: <423262@nixpkgs.nixlore.dev>
References: <423262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423262#issuecomment-3047206216
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Do not** use shallow or treeless clones if you're thinking of contributing to nixpkgs.
Use a blobless clone:

```sh
git clone --filter=blob:none https://github.com/NixOS/nixpkgs.git
```

Blobless clones are safe for all scenarios and much faster than a full clone. They're also not substantially slower than a shallow or treeless clone.

`git gc --aggressive` will bring the clone size down as well, btw (though it takes many minutes). My current full clone after gc is 1.8G.


Anyway, this should just go on a wiki page rather than in-repo docs.
