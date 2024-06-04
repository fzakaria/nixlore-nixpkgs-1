From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove `http-parser`
Date: Tue, 04 Jun 2024 22:09:39 +0000
Message-ID: <317263.c2148494856@nixpkgs.nixlore.dev>
In-Reply-To: <317263@nixpkgs.nixlore.dev>
References: <317263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317263#issuecomment-2148494856
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `sssd`'s dependency  on http-parser was removed with [this commit](https://github.com/SSSD/sssd/commit/10069b1d39e671b7502c5211883c94ceaa91aebb), so the dependency can be dropped.
- `opendht` has replaced http-parser with llhttp as of [this commit](https://github.com/savoirfairelinux/opendht/commit/5a2a20a32f22f5d7f2c734fa65cb31927227a868), so the dependency can be removed as soon as the 3.2.0 update is released.
- `webdis` still requires http-parser, but they have vendored it into their source tree, and will probably not be replacing it anytime soon, per https://github.com/nicolasff/webdis/issues/196.
