From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `tmp.nix`: mount `/tmp` on a `tmpfs`
Date: Fri, 06 Sep 2024 16:17:23 +0000
Message-ID: <338181.c2334399419@nixpkgs.nixlore.dev>
In-Reply-To: <338181@nixpkgs.nixlore.dev>
References: <338181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338181#issuecomment-2334399419
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMO the right thing to do here is have `nix-daemon` use `/var/tmp` and enable `/tmp` on tmpfs by default

(Side note: It should actually preferably be somewhere under `/nix`, because (a) we need to put the temporary directory under there on macOS to get case‐sensitive builds anyway and (b) it makes it more likely that moving/copying things into the store at the end doesn’t cross a file system boundary.)
