From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] prusa-slicer: 2.9.0 -> 2.9.1
Date: Mon, 14 Apr 2025 20:38:19 +0000
Message-ID: <390476.rc2042893548@nixpkgs.nixlore.dev>
In-Reply-To: <390476.rc2042855613@nixpkgs.nixlore.dev>
References: <390476@nixpkgs.nixlore.dev> <390476.rc2042855613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390476#discussion_r2042893548
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -71,29 +72,27 @@ let
> [...]
> -      "WritableDataStoreTraits<ArrItem>::template set" \
> -      "WritableDataStoreTraits<ArrItem>::set"
> -  '';
> +  patches = [
> +    (fetchpatch {
> +      name = "build-with-boost-187";
> +      url = "https://946495.bugs.gentoo.org/attachment.cgi?id=914594";
> +      hash = "sha256-FVCpfkOe8a7zRG7QXoBu6i8I4sFu2i/j+E9uKPGmcec=";

The safe thing would be to vendor this patch into nixpkgs if we don't trust gentoo to not take it down or mess with it otherwise. That said, there is precedence for using gentoo bugtracker (see e.g. https://github.com/NixOS/nixpkgs/blob/ebf4ea63065988cc4e57319e8cba3a7d192274c3/pkgs/development/libraries/clucene-core/2.x.nix#L63), so this is probably good enough. Thanks for checking again!
