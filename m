From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnamer: 2.5.4 -> 2.5.5
Date: Wed, 08 Jan 2025 18:07:01 +0000
Message-ID: <357983.rc1907593641@nixpkgs.nixlore.dev>
In-Reply-To: <357983.patch.b17fd7b4eedf@nixpkgs.nixlore.dev>
References: <357983@nixpkgs.nixlore.dev> <357983.patch.b17fd7b4eedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357983#discussion_r1907593641
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
> @@ -1,31 +1,52 @@
> [...]
> -    ./update_hack.patch
> +  patches = [
> +    # https://github.com/jkwill87/mnamer/pull/291
> +    (fetchpatch {
> +      name = "fix-cached-session-object-error";
> +      url = "https://patch-diff.githubusercontent.com/raw/jkwill87/mnamer/pull/291.patch";
> +      hash = "sha256-b0mD9lLE0cUy3kk6Y04MjJfBXSj8HDApmo4xoBINAwA=";
> +    })

I am skeptical of this patch, but I don't know enough about the project to judge whether this is a valid fix or not. Is that initial session state needed?
