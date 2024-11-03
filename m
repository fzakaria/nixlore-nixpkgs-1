From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sun, 03 Nov 2024 12:31:35 +0000
Message-ID: <351790.c2453411614@nixpkgs.nixlore.dev>
In-Reply-To: <351790@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#issuecomment-2453411614
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> XeTeX on Darwin is now compiled against Core Text/Cocoa, not fontconfig (possibly after rebasing against the latest master). This means the fontconfig file from #228196 does not work on macOS anymore, and the corresponding opentype-fonts test fails. We need to improve the wrapper somehow.

A dirty hack is to patch `texk/web2c/configure` so that the Cocoa test fails, and XeTeX falls back to fontconfig. It might be the best way to go for now, since I can't find any information about making macOS search for fonts in non-standard folders.
