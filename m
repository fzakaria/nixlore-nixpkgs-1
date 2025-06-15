From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sun, 15 Jun 2025 21:14:49 +0000
Message-ID: <406725.c2974695420@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2974695420
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3\. Compile nordvpn with meshnet support (I used overlays to override the existing expression). Note, that `go123` is _required_ to compile nordvpn with telio support bc of [ cmd/cgo: compiler accepts invalid declaration of methods on aliases to C types golang/go#60725](https://github.com/golang/go/issues/60725).

Thanks @dimkNevidimk ! That did in fact resolve the respective build time error:

- https://github.com/ruffsl/nixpkgs/commit/098220c1ed82acaa26e8b96e491681e011bdcb16

Odd that the go section of the languages-frameworks docs makes no mention of this, but then some other docs do:

- https://github.com/NixOS/nixpkgs/blob/c67bae8cd24f6ff98fedabbd6cca51d3f5848a6d/doc/languages-frameworks/go.section.md
- https://github.com/NixOS/nixpkgs/blob/c67bae8cd24f6ff98fedabbd6cca51d3f5848a6d/pkgs/build-support/go/README.md

---

> 6\. Now use `dnsmasq` (as i wasn't able to achieve that with resolved) in order to load hosts from this `/etc/hosts.nordvpnd` in `configuration.nix`. Every time you add new hosts to meshnet you'd need to run `systemctl reload dnsmasq.service` (this can be probably automated somehow?):

@dimkNevidimk , do we need to include inputs for systemd-resolved, resolvectl, resolvconf for NordVPN to detect?

Looks like it prioritizes editing the files last:  

https://github.com/NordSecurity/nordvpn-linux/blob/116ff58d79c13efe6e33467775674bf608dae53f/daemon/dns/dns.go#L29-L59
