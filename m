From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/types: make pattern of strMatching accessible
Date: Tue, 22 Oct 2024 14:42:47 +0000
Message-ID: <350467.rc1810869419@nixpkgs.nixlore.dev>
In-Reply-To: <350467.patch.ad7b2f343896@nixpkgs.nixlore.dev>
References: <350467@nixpkgs.nixlore.dev> <350467.patch.ad7b2f343896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350467#discussion_r1810869419
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -443,6 +443,10 @@ rec {
>        descriptionClass = "noun";
>        check = x: str.check x && builtins.match pattern x != null;
>        inherit (str) merge;
> +      functor = defaultFunctor "strMatching" // {
> +        payload = pattern;

Quick thing for forward compatibility:

```suggestion
        payload = { inherit pattern; };
```
