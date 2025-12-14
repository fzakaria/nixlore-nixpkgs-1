From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] octotail: init at 1.0.17
Date: Sun, 14 Dec 2025 11:15:29 +0000
Message-ID: <419929.c3650728396@nixpkgs.nixlore.dev>
In-Reply-To: <419929@nixpkgs.nixlore.dev>
References: <419929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419929#issuecomment-3650728396
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyppeteer is unmaintained upstream
- there is https://github.com/dgtlmoon/pyppeteer-ng which says its maintained by google's changedetection.io
- [ ] need to check if other projects which depend on it can be made to work with the new one and drop it from nixpkgs

as for octotail
- try pyppeteer-ng and upstream if works
- patch chrome hardcoded path https://github.com/getbettr/octotail/blob/32463004156bc8d30efb4f904bd15f9a500fa695/octotail/browser.py#L106 (allow configuring it via env var)
- nixos module which handles mitm certificates
- see that bin/octotailx exists

externally maintained
- flake
- nixostest upstream e2e script ported, run on real github repo
