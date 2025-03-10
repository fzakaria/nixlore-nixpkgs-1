From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnamer: 2.5.4 -> 2.5.5
Date: Mon, 10 Mar 2025 19:41:09 +0000
Message-ID: <357983.rc1987914159@nixpkgs.nixlore.dev>
In-Reply-To: <357983.rc1987535964@nixpkgs.nixlore.dev>
References: <357983@nixpkgs.nixlore.dev> <357983.rc1987535964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357983#discussion_r1987914159
X-GitHub-Login: FliegendeWurst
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

For small patches we store them in nixpkgs, yes.

I'll see if I can find the guidelines. Really we just need a stable URL, which in practice means we only accept merged commits.
