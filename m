From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add randomHash helper
Date: Sun, 08 Dec 2024 13:25:06 +0000
Message-ID: <362599.rc1874815282@nixpkgs.nixlore.dev>
In-Reply-To: <362599.rc1874607457@nixpkgs.nixlore.dev>
References: <362599@nixpkgs.nixlore.dev> <362599.rc1874607457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362599#discussion_r1874815282
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/deprecated/misc.nix b/lib/deprecated/misc.nix
> @@ -329,6 +329,7 @@ let
>    fakeHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
>    fakeSha256 = "0000000000000000000000000000000000000000000000000000000000000000";
>    fakeSha512 = "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000";
> +  randomHash = builtins.hashString "sha256" (builtins.readFile /proc/sys/kernel/random/uuid);

> tweaking Nix to treat lib.fakeHash FOD specially, so not locking

Probably the only correct way.
