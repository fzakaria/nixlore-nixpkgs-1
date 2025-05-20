From: "alyraffauf" <alyraffauf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: add configurable dataDir and user/group options
Date: Tue, 20 May 2025 11:55:30 +0000
Message-ID: <408902.c2894124992@nixpkgs.nixlore.dev>
In-Reply-To: <408902@nixpkgs.nixlore.dev>
References: <408902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408902#issuecomment-2894124992
X-GitHub-Login: alyraffauf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can't change the permissions of the directory because it's not a directory, it's a symlink. See also: https://github.com/NixOS/nixpkgs/pull/350715 and all the prior art linked there. The correct solution is to bind mount your storage into place.

This does not actually seem like a solution, just a workaround for technical debt, and it's still completely inconsistent with what other *arr modules do and introduces more inconsistencies with the rest of nixos the further you go. Should we change all the other modules to use a DynamicUser?

I'm happy for the PR to be reverted--didn't intend for it to be merged so quickly. But I am not sure why Prowlarr should be configured any differently than other modules (not even just *arr, this general format is common across all nixos service modules).
