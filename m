From: "pitkling" <pitkling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/espanso: fix wayland problems due to missing capabilities
Date: Thu, 01 Aug 2024 15:51:53 +0000
Message-ID: <328890.c2263406364@nixpkgs.nixlore.dev>
In-Reply-To: <328890@nixpkgs.nixlore.dev>
References: <328890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328890#issuecomment-2263406364
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@n8henrie FYI: I did refactor this quite a bit. It is now simply a single, new module `espanso-capdacoverride` that, if enabled, provides a new espanso package (in the config attribute `programs.espanso-capdacoverride.packageOverriden`) which can be used purely on a user-level (so, e.g., manually as a non-root user or as a user-level service via home-manager). It requires no changes to the original espanso package or the system service module at all, so the maintenance burden should be minimal.

At the least, this should make it much easier if anyone wants to use this, even if this is not added to nixpkgs.
