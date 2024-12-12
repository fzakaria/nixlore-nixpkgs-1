From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: conditionally configure system-fw
Date: Thu, 12 Dec 2024 15:57:37 +0000
Message-ID: <320796.r2500091519@nixpkgs.nixlore.dev>
In-Reply-To: <320796@nixpkgs.nixlore.dev>
References: <320796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320796#pullrequestreview-2500091519
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there is at least one problem with this approach:

- upstream updates of the json file will not be applied
- garbage collection of an old json file: depends on whether Nix goes through all of /etc before deleting unreferenced files
