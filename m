From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: expose services.xserver.displayManager.importedVariables
Date: Mon, 24 Jun 2024 19:12:25 +0000
Message-ID: <322000.c2187234730@nixpkgs.nixlore.dev>
In-Reply-To: <322000@nixpkgs.nixlore.dev>
References: <322000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322000#issuecomment-2187234730
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps we could make `importedVariables` readonly, and add an `extraVariables` user-settable option.

That was my original intention with this PR, yes, but then I realised variables defined here and in other modules will be merged into a list by the module system. So is there even a need to? 
https://github.com/NixOS/nixpkgs/blob/560f0817fc6018a895d73d28a401d3a5cd132d38/nixos/modules/services/x11/display-managers/default.nix#L232-L240

Current system just works fine, we just need to make it visible.
