From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsPlain.<system>: init
Date: Thu, 24 Jul 2025 16:03:31 +0000
Message-ID: <423281.c3114030170@nixpkgs.nixlore.dev>
In-Reply-To: <423281@nixpkgs.nixlore.dev>
References: <423281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423281#issuecomment-3114030170
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, we don't have a good way to prevent multiple `import <nixpkgs> { localSystem = foo; }` invocations from leading to multiple evaluations of the package set.
Compared to `pkgsXXX`, this is better defined, with no expectations about preserving `config`, `overlays` or anything besides that.
Without this, users of #423276 will have a worse memory consumption and evaluation time.
If we're not sure, I could localize it to that particular feature and not present it as something to be used by basically anyone.
