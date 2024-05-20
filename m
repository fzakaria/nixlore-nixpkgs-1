From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system: fix the systemd-network-wait-online@ template.
Date: Mon, 20 May 2024 07:49:27 +0000
Message-ID: <308323.c2119873869@nixpkgs.nixlore.dev>
In-Reply-To: <308323@nixpkgs.nixlore.dev>
References: <308323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308323#issuecomment-2119873869
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait... why aren't we using the upstream unit? We can do the same `ExecStart` trick that we do for the non-template version to get the extra wait-online args. And why is our unit name spelled slightly differently (network vs networkd)? I feel like we should just switch to the upstream unit, create a compatibility alias for our misspelling, and possibly find a way to warn about its usage.
