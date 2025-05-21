From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Wed, 21 May 2025 19:37:47 +0000
Message-ID: <409075.rc2101031249@nixpkgs.nixlore.dev>
In-Reply-To: <409075.rc2101000982@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev> <409075.rc2101000982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#discussion_r2101031249
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/ms-edit/package.nix b/pkgs/by-name/ms/ms-edit/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-5GUAHa0/7k4uVNWEjn0hd1YvkRnUk6AdxTQhw5z95BY=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-DEzjfrXSmum/GJdYanaRDKxG4+eNPWf5echLhStxcIg=";
> +  # Requires nightly features
> +  env.RUSTC_BOOTSTRAP = 1;

Personally I would call it a nixpkgs failure for not supplying any way to support nightly Rust, which is pretty commonly used in the rust ecosystem, but I digress as it is outside the scope of this PR.

If it is broken by an update, it is broken. That is part of the nightly contract. As noted above, there may be a better way for using unstable features with a stable toolchain coming down the rustc pipe soonish. But if we look at the current features:

1. Allocator API for all intents and purposes cannot break right now because of RFL
2. Breakpoint seems to be moving forward well
3. cold_path is another RFL feature
4. Let chains are being stabilized
5. linked_list_cursors is stagnant because no one cares to stabilize it, but also isn't in danger of being removed
6. maybe_uninit_fill is moving forward fine 
7. maybe_uninit_slice seems mainly to be looking for someone to drive it towards stabilization
8. maybe_uninit_uninit_array_transpose seems to be moving forward fine
9. os_string_truncate is fairly new, so low risk of being removed soon, but also doesn't seem to be too widely used.

So at the moment I would call it low-risk of being broken any time soon. As the maintainer I think it's fine. Plus the developers seem open to the idea of reducing the dependence on unstable features, so this may be less of an issue in the future.
