From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: Add enable option
Date: Fri, 02 May 2025 21:34:11 +0000
Message-ID: <403687.r2812940223@nixpkgs.nixlore.dev>
In-Reply-To: <403687@nixpkgs.nixlore.dev>
References: <403687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403687#pullrequestreview-2812940223
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

At the very least, this is misleading. It only disables NixOS's management of interfaces. There are other modules under `networking.*` that this doesn't disable, e.g. everything in `nixos/modules/config/networking.nix`.

On top of that, I'm sure there are countless other modules that make the assumption that these options work. You need to look through and find all the ones that need assertions to be added.
