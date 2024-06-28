From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "trivial: make pkgs.writeText always fixed output"
Date: Fri, 28 Jun 2024 11:53:39 +0000
Message-ID: <323094.r2147811936@nixpkgs.nixlore.dev>
In-Reply-To: <323094@nixpkgs.nixlore.dev>
References: <323094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323094#pullrequestreview-2147811936
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This also wouldn't work for dependencies on content-addressed ("floating") outputs, because you only get a placeholder at evaluation time.
The realised CA path only becomes available at build time, so it's not possible to predict the hash part of any floating outputs that are interpolated in the `text`, and that makes predicting the hash of the whole `text` impossible.

Reviewed-by: roberth <roberth@users.noreply.github.com>
