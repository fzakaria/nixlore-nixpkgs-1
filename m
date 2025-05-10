From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 19:21:02 +0000
Message-ID: <405551.rc2083273425@nixpkgs.nixlore.dev>
In-Reply-To: <405551.patch.d882504d0acf@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.patch.d882504d0acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083273425
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
> @@ -103,12 +112,16 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    passthru = {
> -    # libgudev is needed for an optional test but it itself relies on umockdev for testing.
> -    withGudev = false;
> +    features = {
> +      inherit withSystemd;

I don't think there's any reason for `umockdev` to export this condition. It implies that any consumer of `libudev` should indicate in a `passthru` which implementation it's using, which I think is not feasible or necessary.
