From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crow: init at 1.2
Date: Sun, 13 Oct 2024 03:22:50 +0000
Message-ID: <348112.rc1797981933@nixpkgs.nixlore.dev>
In-Reply-To: <348112.rc1797768148@nixpkgs.nixlore.dev>
References: <348112@nixpkgs.nixlore.dev> <348112.rc1797768148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348112#discussion_r1797981933
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow/package.nix b/pkgs/by-name/cr/crow/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "A Fast and Easy to use microframework for the web";
> +    homepage = "https://crowcpp.org/";
> +    maintainers = with maintainers; [ l33tname ];
> +    platforms = platforms.all;
> +    license = licenses.bsd3;

https://github.com/NixOS/nixpkgs/issues/208242

It's generally fine to have it in a small scope like this but still.

Let's say you are trying to use `version` variable from the package attrset, if `rec` is not used and the expression is in the scope of `with lib;`, the expression will still eval, instead of erroring out, having got the `version` from `lib`.


As for `rec` itself, it is [discouraged to use](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370), `finalAttrs` should be used whenever possible as `rec` may cause problems when overriding the package. It's not a perfect solution but still better than `rec`ursion.
