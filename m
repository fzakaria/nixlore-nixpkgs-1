From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 14 Oct 2025 08:42:20 +0000
Message-ID: <421125.rc2428380171@nixpkgs.nixlore.dev>
In-Reply-To: <421125.patch.0ef545933fb1@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev> <421125.patch.0ef545933fb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#discussion_r2428380171
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix

`derivation` is a builtin that is implicitly available in scope. Maybe use `drv` to avoid shadowing it?

`purls` is a list, right? You'd need to concat all `purls` for all `srcs`. I also have a feeling that you could inline `flatten` here to not do the iteration twice, but I might be wrong.
