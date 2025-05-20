From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Tue, 20 May 2025 15:51:17 +0000
Message-ID: <409075.rc2098324388@nixpkgs.nixlore.dev>
In-Reply-To: <409075.rc2098224444@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev> <409075.rc2098224444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#discussion_r2098324388
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/ms-edit/package.nix b/pkgs/by-name/ms/ms-edit/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-5GUAHa0/7k4uVNWEjn0hd1YvkRnUk6AdxTQhw5z95BY=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-DEzjfrXSmum/GJdYanaRDKxG4+eNPWf5echLhStxcIg=";
> +  # Requires nightly features
> +  env.RUSTC_BOOTSTRAP = 1;

Personally I would have a periodically updating nightly rustc in nixpkgs, but that also opens a can of worms of "what happens when a feature is dropped from nightly, and a package depends on it?" Which my answer would be "drop the package until it is fixed upstream." I would not want any more than 1 rustc nightly in the repo, but some would argue for pinned nightlies I'm sure. So I can understand why one would not.
