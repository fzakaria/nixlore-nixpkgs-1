From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: fix build user takeover patch
Date: Sun, 03 Nov 2024 23:41:51 +0000
Message-ID: <353533.c2453622421@nixpkgs.nixlore.dev>
In-Reply-To: <353533@nixpkgs.nixlore.dev>
References: <353533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353533#issuecomment-2453622421
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, unfortunately I don’t think I’m passing the vulnerability check:
```
1 2024-11-03 17:41:09 lh@hal $ guix repl -- ~/setuid-exposure-vuln-check.scm
substitute: updating substitutes from 'https://ci.guix.gnu.org'... 100.0%
substitute: updating substitutes from 'https://berlin.guix.gnu.org'... 100.0%
building path(s) `/gnu/store/fv70syklakafrnyy6l4kml4pffzij14i-maybe-setuid-file'
builder for `/gnu/store/k3qkjmimd77sk6aq233x5vic66mnjiik-maybe-setuid-file.drv' failed with exit code 1
/gnu/store/fv70syklakafrnyy6l4kml4pffzij14i-maybe-setuid-file is setuid: YOUR SYSTEM IS VULNERABLE.

Run 'guix gc' to remove that file and upgrade.
```
