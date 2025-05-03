From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transitions: disable broken test on darwin
Date: Sat, 03 May 2025 02:56:20 +0000
Message-ID: <403532.c2848388026@nixpkgs.nixlore.dev>
In-Reply-To: <403532@nixpkgs.nixlore.dev>
References: <403532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403532#issuecomment-2848388026
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient Hello, thanks for your review! However, the failed packages are due to Darwin sandboxing, which is incompatible with many packages and is disabled on Hydra, as explained in [#353489](https://github.com/NixOS/nixpkgs/issues/353489#issuecomment-2460978124).

I’d be happy to fix a few of them manually (as I did in #403529), but there are simply too many broken packages, and I don’t use sandboxing by default. Testing and fix each of them individually for features that most Darwin users don’t actually rely on doesn’t seem particularly meaningful.
