From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] healthchecks: 2.10 -> 3.3
Date: Thu, 01 Feb 2024 10:40:57 +0000
Message-ID: <282912.c1921022341@nixpkgs.nixlore.dev>
In-Reply-To: <282912@nixpkgs.nixlore.dev>
References: <282912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282912#issuecomment-1921022341
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie This might be due to us [calling manage.py compress during service startup](https://github.com/NixOS/nixpkgs/blob/e4c14cbcbf0f62a9180d9380aa6def021da6d9bd/nixos/modules/services/web-apps/healthchecks.nix#L216), which might might not be supported in debug mode.

can you check whether it works as expected for you if you replace that line with
`${lib.optionalString !cfg.settings.DEBUG "${pkg}/opt/healthchecks/manage.py compress"}`?
