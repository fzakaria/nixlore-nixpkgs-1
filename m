From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 12:47:21 +0000
Message-ID: <346043.rc1786165080@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.556790248f75@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.556790248f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786165080
X-GitHub-Login: emilazy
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

I have mixed feelings about this, but the pragmatic trade‐off probably makes sense. I dislike the idea of Nixpkgs pretending that all the world is a Linux, and I believe that explicit `libiconv` dependencies might still be relevant for other platforms (though IIRC when we investigated it was only very marginal platforms that this applied to). But also it annoys the hell out of people to have to specify this, and I’m in favour of more things Just Working on Darwin, and they’re included in the actual macOS SDK, so yeah sure.
