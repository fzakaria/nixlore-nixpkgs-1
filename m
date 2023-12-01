From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails for multiple packages
Date: Fri, 01 Dec 2023 23:58:59 +0000
Message-ID: <270374.c1836937937@nixpkgs.nixlore.dev>
In-Reply-To: <270374@nixpkgs.nixlore.dev>
References: <270374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270374#issuecomment-1836937937
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like desribed in this issue
https://github.com/NixOS/nixpkgs/issues/271035
my problem could be resolved doing the following

1. `nix store verify --all` to get a list of all corrupted packages
2. `sudo nix store repair <path>` for every path in the list obtained
3. `sudo nixos-rebuild switch` worked again afterwards.
