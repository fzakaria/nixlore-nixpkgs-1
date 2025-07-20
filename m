From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Sun, 20 Jul 2025 01:26:58 +0000
Message-ID: <425068.c3092678946@nixpkgs.nixlore.dev>
In-Reply-To: <425068@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#issuecomment-3092678946
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it directly affects how contributors to nixpkgs and the rest of the nix ecosystem will happen

Contributions to nixpkgs should be using `treefmt` from nixpkgs' dev shell, so in that regard it shouldn't matter what version of nixfmt is packaged in any particular channel.

> I'm a bit worried about the effects of not having a formatter on stable that reflects the Nixpkgs formatting, not just for Nixpkgs but also for third-party projects with less elaborate pinning mechanisms in CI.

I agree, some consistency would be better.

I believe we usually backport updates to unstable software, so it makes sense to  backport the update to `nixfmt-rfc-style`, so that the package is up to date.

But I'm still not convinced we should backport the rename. Switching which package the `nixfmt` attribute refers to feels like something that should only be done on unstable.

_(I was mostly thinking about the rename in my last comment, not the package bump itself)_
