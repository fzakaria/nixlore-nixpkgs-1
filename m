From: "crs-" <crs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` produces a new generation but does not take effect otherwise
Date: Sun, 26 May 2024 00:47:45 +0000
Message-ID: <305161.c2131823874@nixpkgs.nixlore.dev>
In-Reply-To: <305161@nixpkgs.nixlore.dev>
References: <305161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305161#issuecomment-2131823874
X-GitHub-Login: crs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not shure whether it's for the same reason, but I was facing the same problem today.

**Steps to reproduce**

* Log in to nixos as root
* create a folder "/export" 
* change the owner of "/export" to nobody:nogroup
* change something in configuration.nix
* run "nixos-rebuild switch" 

**Behavior**
* The configuration is evaluated 
* In case of an error it fails 
* In case of a successful rebuild no changes were applied to the system 

After deleting the folder "/export" nixos-rebuild switch seems to apply the changes as expected.
