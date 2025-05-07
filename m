From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxide-rs: 0.9.0+20241204.0.0 -> 0.12.0+20250604.0.0
Date: Wed, 07 May 2025 18:32:33 +0000
Message-ID: <403094.c2859822115@nixpkgs.nixlore.dev>
In-Reply-To: <403094@nixpkgs.nixlore.dev>
References: <403094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403094#issuecomment-2859822115
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've managed to reproduce the issue on a 24.11 host where lix is the daemon. It is random and does not fail every time. The failure also happens if i use nix 2.24.14 to invoke the lix daemon. I cannot reproduce the issue on my nixos-unstable lix host. Looking at the expression i see leaveDotGit being set, and it is known to be unstable. You can grep around in nixpkgs for `leaveDotGit` to view common workarounds which usually entails extracting the info you need then deleting .git 

EDIT: remember to refresh the hash each time you modify src.postFetch
