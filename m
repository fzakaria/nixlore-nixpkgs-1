From: "qaristote" <qaristote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch --build-host requires sudo
Date: Thu, 28 Nov 2024 22:35:55 +0000
Message-ID: <303190.c2506821435@nixpkgs.nixlore.dev>
In-Reply-To: <303190@nixpkgs.nixlore.dev>
References: <303190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303190#issuecomment-2506821435
X-GitHub-Login: qaristote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the implementation of `nixos-rebuild`:

https://github.com/NixOS/nixpkgs/blob/02fe29395df8e5571291ebcc6114f94dd33f722b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L212-L227

The offending call to `sudo` is inserted because the variable `$useSudo` is set to 1. The only place I could find this variable to be set is when dealing with target hosts:

https://github.com/NixOS/nixpkgs/blob/02fe29395df8e5571291ebcc6114f94dd33f722b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L244-L258

So `sudo` is inserted when `$remoteSudo` is not the empty string. The only case I found where `$remoteSudo` is set is when the `--use-remote-sudo` flag is used:

https://github.com/NixOS/nixpkgs/blob/02fe29395df8e5571291ebcc6114f94dd33f722b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L164-L166

All in all, I don't understand what's happening because the bug you described still happens even when `--use-remote-sudo` isn't used. But there's a very easy temporary fix (successfully tested on my side): create your own copy of the `nixos-rebuild` script, remove the part where `sudo` is inserted, and use this modified script to rebuild your system.
