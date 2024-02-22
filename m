From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZLUDA: init at 3
Date: Thu, 22 Feb 2024 13:52:55 +0000
Message-ID: <288644.rc1499275960@nixpkgs.nixlore.dev>
In-Reply-To: <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
References: <288644@nixpkgs.nixlore.dev> <288644.patch.9f27b3505322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288644#discussion_r1499275960
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zluda/package.nix b/pkgs/by-name/zl/zluda/package.nix

Yes, looks like `vergen` is using the version control information to inject some impurities at build time. Not familiar with this, but I of note maybe that there's a `VERGEN_GIT_SHA` env variable, and a `"git"` crate feature:

- https://github.com/vosen/ZLUDA/blob/4a81dbffb5ce37be0f999476ce69c444d9ec77c8/zluda/src/impl/cache.rs#L34
- https://github.com/vosen/ZLUDA/blob/4a81dbffb5ce37be0f999476ce69c444d9ec77c8/zluda/Cargo.toml#L49
