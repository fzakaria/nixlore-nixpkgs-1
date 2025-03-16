From: "TheAwesome98-Real" <TheAwesome98-Real@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: after 24.11 update, `rust-analyzer`, `arrterian.nix-env-selector`, and `vscode` no longer work together
Date: Sun, 16 Mar 2025 16:15:05 +0000
Message-ID: <373450.c2727523095@nixpkgs.nixlore.dev>
In-Reply-To: <373450@nixpkgs.nixlore.dev>
References: <373450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373450#issuecomment-2727523095
X-GitHub-Login: TheAwesome98-Real
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the issue is arrterian/nix-env-selector#95—it was actually that the new version of nix released with 24.11 changed `$TMPDIR`, in which rustc placed its build artefacts. this directory didn't exist. as i said on that issue, i don't think nix or rustc should create this directory, but that extension itself should
