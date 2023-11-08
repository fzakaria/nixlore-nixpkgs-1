From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dia: use wrapGAppsHook to make open dialog not segfault
Date: Wed, 08 Nov 2023 21:30:46 +0000
Message-ID: <266330.c1802711346@nixpkgs.nixlore.dev>
In-Reply-To: <266330@nixpkgs.nixlore.dev>
References: <266330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266330#issuecomment-1802711346
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the segfault on both NixOS and an instance of Nix running in WSL Ubuntu. The commit I checked against in WSL was 4098c3ef3cb76ae5b0f68bf02f5ac02e9f2156bb. When trying to reproduce, make sure you don't have GSetting schemas configured somehow (e.g. via `GSETTINGS_SCHEMAS_PATH` or in `XDG_DATA_DIR`/`HOME`, etc.).
