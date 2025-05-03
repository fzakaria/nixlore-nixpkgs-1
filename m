From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gz-math: init at 9.1.0
Date: Sat, 03 May 2025 20:15:55 +0000
Message-ID: <401753.rc2072459077@nixpkgs.nixlore.dev>
In-Reply-To: <401753.rc2072048366@nixpkgs.nixlore.dev>
References: <401753@nixpkgs.nixlore.dev> <401753.rc2072048366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401753#discussion_r2072459077
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-math/package.nix b/pkgs/by-name/gz/gz-math/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    gz-cmake
> +  ];
> +
> +  buildInputs = [
> +    gz-utils
> +    eigen
> +    ruby
> +    swig

If you're not planning to build the ruby bindings (ruby in nixpkgs seems to be a bit unpopular afaik, not much activity), then you can just remove `ruby` and `swig` from this list. They should never have been in `buildInputs` anyway, as they are not required by `gz-math`, but are invoked by `cmake` instead.
