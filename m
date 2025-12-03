From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] asio: 1.24.0 -> 1.36.0
Date: Wed, 03 Dec 2025 12:12:55 +0000
Message-ID: <414478.rc2584875895@nixpkgs.nixlore.dev>
In-Reply-To: <414478.patch.61ff7d362ef2@nixpkgs.nixlore.dev>
References: <414478@nixpkgs.nixlore.dev> <414478.patch.61ff7d362ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414478#discussion_r2584875895
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asio/package.nix b/pkgs/by-name/as/asio/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  sourceRoot = "${finalAttrs.src.name}/asio";
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  # Only used for test coverage
> +  checkInputs = [
> +    openssl
> +    boost

I decided to stop propagating boost because it seems that asio headers can change whether to use boost or std namespace according to the definition of macros, and downstream consumers may not like the boost version we provide.

I also tried various `--with-boost`, and I'm very sure asio found the boost header (`checking for boost/noncopyable.hpp... yes`), but it didn't affect our output.

At the same time, considering that people who use asio may want to avoid boost, let's not propagate it by default.
