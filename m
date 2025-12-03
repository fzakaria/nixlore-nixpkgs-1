From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgres fails to start when template database with collation version mismatch is needed at startup
Date: Wed, 03 Dec 2025 12:06:40 +0000
Message-ID: <318777.c3606545274@nixpkgs.nixlore.dev>
In-Reply-To: <318777@nixpkgs.nixlore.dev>
References: <318777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318777#issuecomment-3606545274
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you meant to link https://github.com/NuschtOS/nixos-modules/blob/1e03233c1b662f91c5ff8c7dba1a0a693a930e51/modules/postgres.nix#L417-L419. That doesn't address my proposal at all.
You can do that easily, yes, but it would potentially corrupt your data, if you have strings in your db where the collation changed (see the AWS blog post I linked). Using a pinned collation would sidestep those issues while still allowing other updates to glibc without having to worry about this.
