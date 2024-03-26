From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Tue, 26 Mar 2024 11:12:15 +0000
Message-ID: <269586.rc1539027746@nixpkgs.nixlore.dev>
In-Reply-To: <269586.patch.37b853dc21e0@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev> <269586.patch.37b853dc21e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#discussion_r1539027746
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -575,6 +575,46 @@ rec {
> [...]
> +    ```
> +    :::
> +  */
> +  getExistingAttrs =
> +    # A list of attribute names to get out of `attrs`.
> +    names:
> +    # The set to get the named attributes from.
> +    attrs: getAttrs (intersectLists (attrNames attrs) names) attrs;

I believe an implementation using `intersectAttrs` would be more efficient.
