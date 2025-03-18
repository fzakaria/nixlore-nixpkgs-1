From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Tue, 18 Mar 2025 01:18:39 +0000
Message-ID: <374771.c2731336743@nixpkgs.nixlore.dev>
In-Reply-To: <374771@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#issuecomment-2731336743
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error I get is `could not load vulkan info: Could not read vulkan info for device`. Looking at the source code, I think this is because the `vulkaninfo --json=<GPU id>` command failed.

@damiankorcz can you try the following?
1. Run `vulkaninfo` and note your GPU id. Should be in a line like so: `GPU id : 0 (Intel(R) UHD Graphics (ICL GT1)):`
2. Run `vulkaninfo --json=<GPU id>`

Also, please post the output of `lact daemon` and `lact` commands.
