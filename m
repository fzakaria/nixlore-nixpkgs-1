From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnamer: 2.5.4 -> 2.5.5
Date: Mon, 10 Mar 2025 19:49:53 +0000
Message-ID: <357983.rc1987925237@nixpkgs.nixlore.dev>
In-Reply-To: <357983.rc1987535964@nixpkgs.nixlore.dev>
References: <357983@nixpkgs.nixlore.dev> <357983.rc1987535964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357983#discussion_r1987925237
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
> @@ -1,31 +1,52 @@
> [...]
>  
> -    # author reads a private property that changed between versions
> -    ./update_hack.patch
> +  patches = [
> +    # https://github.com/jkwill87/mnamer/pull/291
> +    (fetchpatch {
> +      name = "fix-cached-session-object-error";
> +      url = "https://patch-diff.githubusercontent.com/raw/jkwill87/mnamer/pull/291.patch";

Ah I see, thanks. I deleted the other checked in patches and added this as a checked in patch. Hopefully the net removal of patches helps.
