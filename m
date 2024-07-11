From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix array handling in rust hooks
Date: Thu, 11 Jul 2024 19:49:30 +0000
Message-ID: <326365.c2223777389@nixpkgs.nixlore.dev>
In-Reply-To: <326365@nixpkgs.nixlore.dev>
References: <326365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326365#issuecomment-2223777389
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that there's `checkFlags` and `checkFlagsArray`. The first one is a simple string, which can be set from nix, and the second one is an array. Nix can't set bash arrays, so `checkFlagsArray` can only be set from within bash.

If you need `cargoBuildFlagsArray`, you should just add it, because `cargoBuildFlags` isn't supposed to be an array.
