From: "beeb" <beeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trufflehog: wrapProgram to ignore updater
Date: Wed, 08 Jan 2025 07:15:36 +0000
Message-ID: <365996.c2576907171@nixpkgs.nixlore.dev>
In-Reply-To: <365996@nixpkgs.nixlore.dev>
References: <365996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365996#issuecomment-2576907171
X-GitHub-Login: beeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey that broke every instance of the usage of trufflehog which already had `--no-update`, because trufflehog doesn't accept duplicate CLI args... In my team some people use the nix version and other people don't, and so we can't use the same command for everyone because some require the `--no-update` and nix users can't have it (twice). So our git pre-commit hooks are broken for half the team.
