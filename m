From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: generic settings; handle secrets better. + fix racy test
Date: Sun, 13 Jul 2025 18:37:33 +0000
Message-ID: <424481.rc2203489059@nixpkgs.nixlore.dev>
In-Reply-To: <424481.rc2203052223@nixpkgs.nixlore.dev>
References: <424481@nixpkgs.nixlore.dev> <424481.rc2203052223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424481#discussion_r2203489059
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -28,106 +100,86 @@ in
>      };
>  
>      listenAddress = lib.mkOption {
> -      description = "MeiliSearch listen address.";
> -      default = "127.0.0.1";
> +      default = "localhost";

See https://github.com/NixOS/nixpkgs/pull/424481#issuecomment-3064477736

> this matches the upstream default

---

Some other parameters like `max_index_size` also previously did not match their upstream defaults (that one *was* 100 MB here, but like 2 TB upstream), which now inherit their upstream defaults by not having a default here. 

I figured that it makes sense for this to also match the upstream default; otherwise, besides `no_analytics` and `db_path` (which both have good reasons for being different), this would be the only option that has a different default. 

The difference *is* actually significant: [setting `localhost` will listen on IPv6 also](https://docs.rs/actix-web/4.11.0/actix_web/struct.HttpServer.html#method.bind). I think that makes more sense as a default; which is why that's what upstream uses anyways.

But it's unlikely to break anyone's configuration: this default value is strictly a "superset" of the previous default value.

---

The primary motivation is to eliminate as many "diverging" defaults as possible: now, the *only* differences from upstream's is `db_path` and `no_analytics`. The different `db_path` is out of scope for this PR as it is nontrivial and potentially breaking to fix, and the `no_analytics=true` shouldn't be changed. None of the other diverging defaults (including the listening adress) were ever a *significant* difference.
