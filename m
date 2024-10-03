From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 21:39:28 +0000
Message-ID: <346043.rc1786872635@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786165080@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786165080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786872635
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix b/pkgs/by-name/ap/apple-sdk/common/propagate-inputs.nix
> @@ -0,0 +1,73 @@
> [...]
> +        platforms
> +        ;
> +    };
> +  };
> +in
> +self: super: {
> +  # These packages are propagated only because other platforms include them in their libc (or otherwise by default).
> +  # Reducing the number of special cases required to support Darwin makes supporting it easier for package authors.

The majority in nixpkgs are some form of  `lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ]`. I want to make those all go away. It adds unnecessary friction for people trying to support Darwin without access to Darwin hardware.
