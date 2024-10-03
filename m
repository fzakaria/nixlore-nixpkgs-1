From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:42:01 +0000
Message-ID: <346043.rc1786154267@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786154267
X-GitHub-Login: emilazy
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

This removal needed to make some builds work, right? I think it’d be good to document that here rather than just describing it as not being useful, which might cause annoying busybodies like me to argue about this in the future.
