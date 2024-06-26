From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage0-posix: move to top-level
Date: Wed, 26 Jun 2024 23:05:16 +0000
Message-ID: <322422.c2192762407@nixpkgs.nixlore.dev>
In-Reply-To: <322422@nixpkgs.nixlore.dev>
References: <322422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322422#issuecomment-2192762407
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies, but I must disagree with this approach. minimal-bootstrap was designed to be self-contained and not to be re-used in parts. It was made non-discoverable at the top-level on purpose to prevent use of bootstrapping intermediate packages that may be broken or incomplete. Bootstrap components should also not be considered a stable interface for external dependencies.

In place of this may I suggest creating a second version of stage0-posix as a top level package.
