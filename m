From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhcpcd: harden and run as unprivileged user
Date: Fri, 11 Oct 2024 17:41:51 +0000
Message-ID: <336988.c2407866033@nixpkgs.nixlore.dev>
In-Reply-To: <336988@nixpkgs.nixlore.dev>
References: <336988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336988#issuecomment-2407866033
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`NoNewPrivileges = true` has the effect of restricting `CapInh` to be <= `CapPrm` in all of the places in which `CapInh` is actually _used_. i.e. try making a setcap binary for one of the bits that are in `CapInh` but not `CapPrm`. it won't actually grant those caps, so in _effect_ the two capability sets you show are equivalent, given NoNewPrivileges.

i don't think there's much harm in setting CapabilityBoundingSet, but if you trust that the capability system behaves as described, there's no need.

see: `man PR_SET_NO_NEW_PRIVS` and `man capabilities` (in the section for `Inheritable`)
