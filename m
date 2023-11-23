From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-agent: add dependencies for its extensions
Date: Thu, 23 Nov 2023 22:22:16 +0000
Message-ID: <266310.c1824966453@nixpkgs.nixlore.dev>
In-Reply-To: <266310@nixpkgs.nixlore.dev>
References: <266310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266310#issuecomment-1824966453
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> waagent has a list of runtime dependencies [here](https://github.com/NixOS/nixpkgs/blob/c4086e5ce97e877be645812e614add3005455a4c/pkgs/applications/networking/cluster/waagent/default.nix#L34). Is there a difference between adding extra dependencies to that list and to the service path like in this PR?

In fact, I think we should put dependencies into `pkgs/applications/networking/cluster/waagent/default.nix`, because `udev` also uses `waagent` [here](https://github.com/Atry/nixpkgs/blob/05a19f48a9f72d71954784ca6adaa365e95738e9/nixos/modules/virtualisation/azure-agent.nix#L203). The dependencies added by this PR would not be visible to `udev`.
