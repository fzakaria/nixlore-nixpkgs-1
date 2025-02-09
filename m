From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owntone: init at 28.11
Date: Sun, 09 Feb 2025 19:53:33 +0000
Message-ID: <380701.r2604445536@nixpkgs.nixlore.dev>
In-Reply-To: <380701@nixpkgs.nixlore.dev>
References: <380701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380701#pullrequestreview-2604445536
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build fails for me on x86_64-linux with:
```
error: hash mismatch in fixed-output derivation '/nix/store/cmhh3kkvcsg38fmagvfhp6jq4ar4vicj-source.drv':
        likely URL: https://github.com/owntone/owntone-server/archive/28.11.tar.gz
         specified: sha256-3cUW6Tu/tTTngeQJjpfDCDmH7wdzmdzGvO3Ge4FodFs=
            got:    sha256-lUelBZy7kAJ9tkvVbmxfXHiANJvhrnQydZkWiuoYTNU=
error: 1 dependencies of derivation '/nix/store/14yalg9i45d9ajmhq35xl79i26r82gzv-owntone-28.11.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d0riw84nhib7grk572qm2yhm9v4vwbha-review-shell.drv' failed to build
```

we probably need an if statement to check the host architecture and specify differing hashes accordingly here, or is it not supposed to build on x86_64-linux?
