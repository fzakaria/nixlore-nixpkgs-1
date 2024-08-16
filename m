From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd/initrd: don't allow `emergencyAccess` to be null
Date: Fri, 16 Aug 2024 18:44:59 +0000
Message-ID: <335047.c2293989000@nixpkgs.nixlore.dev>
In-Reply-To: <335047@nixpkgs.nixlore.dev>
References: <335047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335047#issuecomment-2293989000
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to admit, compared to https://github.com/NixOS/nixpkgs/pull/334337, I'm liking this less. It's now tristate instead of quad-state but the benefit from that doesn't justify the overhead IMO. I'm assuming that making the emergency pw match the root pw is really common.

Wdyt about splitting the option into two instead: `.emergencyAccess` (type bool) and `.emergencyAccessPasswd` (type passwdEntry)? (Naming up to you.)
