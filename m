From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-hop: init at 2.17.0
Date: Sun, 25 May 2025 16:10:43 +0000
Message-ID: <397937.c2907918727@nixpkgs.nixlore.dev>
In-Reply-To: <397937@nixpkgs.nixlore.dev>
References: <397937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397937#issuecomment-2907918727
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because of past experience I'm a fan of tests.

Good point. I couldn't yet figure out how to disable *only* the failing tests.

> Even a simple version test already helps a lot IMO.
> 
> https://github.com/Nebucatnetzer/nixpkgs/blob/master/pkgs/by-name/dm/dmarc-report-converter/package.nix#L30

Good idea! How would I do that here? This derivation provides the following executables:
name | supports `--version` | supports `--help`
---|---|---
`hop-conf` | ✅¹ | ✅¹
`hop-encrypt` | ❌³ | ❌³
`hop-gui` | ❌² | ❌²
`hop-import` | ✅¹ | ✅¹
`hop-run` | ✅¹ | ✅¹
`hop-search` | ✅¹ | ✅¹
`hop-server` | ❌³ | ❌³

---
¹ but exit code is `1`
² launches the GUI no matter what options I pass
³ but outputs usage information when invoked with unexpected options
