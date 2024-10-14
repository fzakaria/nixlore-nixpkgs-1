From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnvidia-container: 1.9.0 -> 1.16.2
Date: Mon, 14 Oct 2024 06:48:30 +0000
Message-ID: <347867.rc1798845706@nixpkgs.nixlore.dev>
In-Reply-To: <347867.rc1796703939@nixpkgs.nixlore.dev>
References: <347867@nixpkgs.nixlore.dev> <347867.rc1796703939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347867#discussion_r1798845706
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch b/pkgs/by-name/li/libnvidia-container/fix-library-resolving.patch

I gave this a more thorough review and *think* that `ldconfig` is ran on all systems (NixOS and non-NixOS), but the system cache (i.e. `/etc/ld.so.conf` and `/etc/ld.so.cache`) are not used. Instead, the special `/tmp/ld.so.conf.nvidia-host` and `/tmp/ld.so.cache.nvidia-host` directories are used for the resolving of nvidia libraries. This should (under the assumption of nothing else using this cache) not cause any impurities on either system. This essentially ensures the precedence of steps 0 through 2 in your list, but not 3. I would also advocate to not implement step 3 here, as I really wouldn't like to maintain such a complex patch (for a library which is unnecessarily complex already).
