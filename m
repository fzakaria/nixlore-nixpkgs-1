From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Thu, 24 Oct 2024 07:12:04 +0000
Message-ID: <350736.rc1814397882@nixpkgs.nixlore.dev>
In-Reply-To: <350736.rc1814176489@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev> <350736.rc1814176489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#discussion_r1814397882
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

These aliases-to‐throws are not cleaned up by `maintainers/scripts/remove-old-aliases.py`, which caused manual toil related to evaluation issues recently when cleaning up old `throw`s. We should avoid this pattern due to the automation issues it causes.
