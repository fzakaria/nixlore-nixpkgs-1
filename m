From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamescope: 3.12.5 -> 3.13.19
Date: Mon, 08 Jan 2024 14:08:24 +0000
Message-ID: <271422.c1881081656@nixpkgs.nixlore.dev>
In-Reply-To: <271422@nixpkgs.nixlore.dev>
References: <271422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271422#issuecomment-1881081656
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR Vulkan stack uses `XDG_DATA_DIRS` for searching layers, which includes systemPackages, but our NixOS module for gamescope replaces `.out` in systemPackages with a wrapper with args+envs and/or a wrapper with sec bits. Having the layer in `.lib` allows you to address this without any chance of conflict or fuzz.
