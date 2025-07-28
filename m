From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c99sh: init at 1.1.1
Date: Mon, 28 Jul 2025 06:56:00 +0000
Message-ID: <422311.c3125799720@nixpkgs.nixlore.dev>
In-Reply-To: <422311@nixpkgs.nixlore.dev>
References: <422311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422311#issuecomment-3125799720
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why stdenvNoCC? the scripts use cc under the hood, so they need to be wrapped (with makeWrapper) or patched (with patsh)

@acid-bong Would it make more sense to use `stdenvNoCC` since the C compiler is not used at build time?  Currently, `substituteInPlace` is used to patch in the `cc` path, but that doesn't require `cc` in `stdenv`.
