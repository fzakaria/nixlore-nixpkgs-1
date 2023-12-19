From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: fix darwin build
Date: Tue, 19 Dec 2023 22:45:16 +0000
Message-ID: <275377.c1863575637@nixpkgs.nixlore.dev>
In-Reply-To: <275377@nixpkgs.nixlore.dev>
References: <275377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275377#issuecomment-1863575637
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aqrln you have extra double quotes and `link-arg` instead of `link-args` in there, that won't work.
```
substituteInPlace .cargo/config.toml --replace "link-args=-fuse-ld=lld " "link-args="
```
if you want to use `substituteInPlace`.

Edit: and we still need `link-args=` for the other `-weak_framework` flags apparently.
