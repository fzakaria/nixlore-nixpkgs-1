From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ruby 3.3 cross
Date: Thu, 10 Oct 2024 19:35:52 +0000
Message-ID: <347758.c2405891598@nixpkgs.nixlore.dev>
In-Reply-To: <347758@nixpkgs.nixlore.dev>
References: <347758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347758#issuecomment-2405891598
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The references seem to be in `exts.mk` files in debug-1.9.1 and rbs-3.4.0:
```
/nix/store/4ribmkavirhcjrq008acbxh2m6xqknwg-ruby-armv7l-unknown-linux-gnueabihf-3.3.4/lib/ruby/gems/3.3.0/gems/debug-1.9.1/exts.mk:       /nix/store/c77wdd4fb0llq37bpmfr73m7s7r1j068-ruby-3.3.4/bin/ruby --disable=gems -I/build/ruby-3.3.4 -rarmv7l-linux-eabihf-fake  \
/nix/store/4ribmkavirhcjrq008acbxh2m6xqknwg-ruby-armv7l-unknown-linux-gnueabihf-3.3.4/lib/ruby/gems/3.3.0/gems/rbs-3.4.0/exts.mk:       /nix/store/c77wdd4fb0llq37bpmfr73m7s7r1j068-ruby-3.3.4/bin/ruby --disable=gems -I/build/ruby-3.3.4 -rarmv7l-linux-eabihf-fake  \
```
It seems like shipping exts.mk is [not intended](https://bugs.ruby-lang.org/issues/13417). They're also there in the non-crossbuilt package (but of course there don't trigger the validation)

Updating to 3.3.5 doesn't change anything :)
