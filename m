From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Mon, 19 May 2025 17:49:49 +0000
Message-ID: <384691.rc2096230925@nixpkgs.nixlore.dev>
In-Reply-To: <384691.rc2094133724@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.rc2094133724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2096230925
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/fix-plugin-copy.patch b/pkgs/applications/networking/mumble/fix-plugin-copy.patch

`options.binary_dir` is actually `$out` on nix. I am not sure why the structure of that folder is different in nix than it is in their build, do you happen to have an idea why that might be? I was conjecturing that this might be some nix preset for cmake to make the build output more compatible with the way the different outputs work in nix? But I have not yet found a way to verify this.

If that should be the case, then we can probably forget upstreaming that patch.
