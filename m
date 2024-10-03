From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:32:45 +0000
Message-ID: <346043.rc1786867055@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786154267@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786154267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786867055
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix b/pkgs/by-name/ap/apple-sdk/common/process-stubs.nix
> @@ -0,0 +1,44 @@
> [...]
> +  libtapi,
> +}:
> +
> +let
> +  removedDylibs = [
> +    # Without headers, this isn’t very useful. Headers can’t be distributed.
> +    "/usr/lib/system/libcorecrypto.dylib"
> +  ];

I’m removing the corecrypto stubs from the SDK because the corecrypto license is non-free, can’t use.

There is corecrypto source and headers included with xnu. It has both the non-free corecrypto license and APSL 2.0, but the latter seems like a mistake.
