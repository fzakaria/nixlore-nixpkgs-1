From: "AnyTimeTraveler" <AnyTimeTraveler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aphorme: init at 0.1.19
Date: Sun, 21 Apr 2024 13:59:46 +0000
Message-ID: <304603.rc1573762474@nixpkgs.nixlore.dev>
In-Reply-To: <304603.rc1573593280@nixpkgs.nixlore.dev>
References: <304603@nixpkgs.nixlore.dev> <304603.rc1573593280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304603#discussion_r1573762474
X-GitHub-Login: AnyTimeTraveler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/aphorme/package.nix b/pkgs/by-name/ap/aphorme/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  cargoHash = "sha256-aFoy5KTapx+5aIzvDwMfjxZQ6WKQtvX3h7rNX4LBeN8=";
> +
> +  # No tests exist
> +  doCheck = false;
> +
> +  buildInputs = [
> +    fontconfig

Turns out that none of that is required :)

I removed all of the dependencies and then only added the ones back in that were actually needed.

Some of the `buildInput` dependencies were required for building a statically linked version of this program, that's why they were in here in the first place.

With this dynamically linked program, none of the `buildInput`s were required.
