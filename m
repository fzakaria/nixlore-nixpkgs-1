From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] lakectl: init at 1.53.0
Date: Fri, 28 Mar 2025 09:47:57 +0000
Message-ID: <393887.c2760746949@nixpkgs.nixlore.dev>
In-Reply-To: <393887@nixpkgs.nixlore.dev>
References: <393887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393887#issuecomment-2760746949
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR uses the `finalAttrs` for `buildGoModule`, but this has not been backported to 24.11.
Either backport the PRs that are needed to have this working in the stable branch (it has been done for `buildRustPackage`) or change this code to use `rec` instead.

(or forget about the backport if it was made by mistake).
