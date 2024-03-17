From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kana: init at 1.4
Date: Sun, 17 Mar 2024 16:37:59 +0000
Message-ID: <292120.rc1527558671@nixpkgs.nixlore.dev>
In-Reply-To: <292120.rc1506374174@nixpkgs.nixlore.dev>
References: <292120@nixpkgs.nixlore.dev> <292120.rc1506374174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292120#discussion_r1527558671
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kana/package.nix b/pkgs/by-name/ka/kana/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +  ] ++ (with gst_all_1; [
> +    gstreamer
> +    gst-plugins-base
> +    gst-plugins-bad
> +    gst-plugins-good
> +  ]);
> +
> +  meta = with lib; {

> Nothing in the nix.dev link indicates that `meta = with lib;` is unacceptable - that's a separate case from `with lib;` at the top of a file.

`with lib;` around meta set invariably bring the issue of nested `with`. 
The most typical usage is something like 

```nix
meta = with lib; {
   maintainers = with maintainers; . . . ;
   platforms = with platforms; . . . ;
}
```

And the [nix.dev link](https://nix.dev/guides/best-practices.html#with-scopes) says, among other things:

> When more than one with used, it’s not clear anymore where the names are coming from.

Therefore, I believe that avoiding instances of `meta = with lib;` are worth removing **and** is in line with the arguments of that link.

Further, removing nested `with` and restricting `with` to single-line expressions is more manageable than removing `with` unconditionally, therefore  being a good compromise.

> I do not consider this worth blocking a review on.

Neither I.
But I will blame GitHub: it has no such a thing as a "yellow" unblocking review. 
On the other hand, I have no power to block a PR indefinitely.
