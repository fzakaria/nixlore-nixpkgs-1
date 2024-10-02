From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cables: init at 0.3.2
Date: Wed, 02 Oct 2024 13:45:50 +0000
Message-ID: <345452.rc1784560358@nixpkgs.nixlore.dev>
In-Reply-To: <345452.rc1781749361@nixpkgs.nixlore.dev>
References: <345452@nixpkgs.nixlore.dev> <345452.rc1781749361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345452#discussion_r1784560358
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cables/package.nix b/pkgs/by-name/ca/cables/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Standalone version of cables, a tool for creating beautiful interactive content.";
> +    homepage = "https://cables.gl/standalone";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ rubikcubed ];
> +    platforms = [ "x86_64-linux" ];

If it's our fault (in the extended sense that either something doesn't work, or we just didn't care to package and test it for other platforms, or nix just doesn't support it yet like windows), then we put them in `platforms` to say that the upstream software supports it, but also list it in the `broken` field to say that we don't support it (yet).

In this case, there are a bunch of extra download links for all popular platforms but we haven't packaged any other than x86_64 linux. And that's fine, it's certainly better than nothing :)
