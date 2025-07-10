From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Thu, 10 Jul 2025 23:43:32 +0000
Message-ID: <420575.c3059551604@nixpkgs.nixlore.dev>
In-Reply-To: <420575@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#issuecomment-3059551604
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like evaluation is failing because the parallel eval runs with `checkMeta = true` and some of your tests add unknown attributes to `meta`: https://github.com/NixOS/nixpkgs/actions/runs/16207635179/job/45761426546#step:5:552
