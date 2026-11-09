From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.composeExtensions: unify the api to use overlays
Date: Mon, 09 Nov 2026 15:44:13 +0000
Message-ID: <333389.rc4514674104@nixpkgs.nixlore.dev>
In-Reply-To: <333389.patch.7dfbdaaf7cb9@nixpkgs.nixlore.dev>
References: <333389@nixpkgs.nixlore.dev> <333389.patch.7dfbdaaf7cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333389#discussion_r4514674104
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -334,11 +343,7 @@ rec {
> [...]
>      : 4\. Function argument
>    */
> -  composeExtensions =
> -    f: g: final: prev:
> -      let fApplied = f final prev;
> -          prev' = prev // fApplied;
> -      in fApplied // g final prev';
> +  composeExtensions = lib.warn "'composeManyExtensions a b' is deprecated. Use 'composeManyExtensions [a b]' instead." _composeExtensions;

```suggestion
  composeExtensions = lib.warn "'composeExtensions a b' is deprecated. Use 'composeManyExtensions [a b]' instead." _composeExtensions;
```
