From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] gitleaks: 8.18.2 -> 8.18.3
Date: Fri, 16 Aug 2024 23:14:25 +0000
Message-ID: <335265.c2294433063@nixpkgs.nixlore.dev>
In-Reply-To: <335265@nixpkgs.nixlore.dev>
References: <335265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335265#issuecomment-2294433063
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds https://github.com/gitleaks/gitleaks/commit/02808f45d038526bfcceebcbf6421c1047997ff9, which prevents the `hashicorp-tf-password` rule from matching in non-`.tf` or `.hcl` files.

The `hashicorp-tf-password` regex is very broad, so this rule triggered on lines like `fuePassword = "swordfish"` and `userPassword = "password"` in our codebase.
