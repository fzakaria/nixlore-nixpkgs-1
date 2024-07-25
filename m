From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.strings: add `trim`
Date: Thu, 25 Jul 2024 22:12:34 +0000
Message-ID: <315411.rc1692202381@nixpkgs.nixlore.dev>
In-Reply-To: <315411.patch.aad87c2aa8d0@nixpkgs.nixlore.dev>
References: <315411@nixpkgs.nixlore.dev> <315411.patch.aad87c2aa8d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315411#discussion_r1692202381
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -157,6 +157,70 @@ rec {
> [...]
> +  trimWith =
> +    {
> +      # Trim leading whitespace
> +      start ? false,
> +      # Trim trailing whitespace
> +      end ? false,
> +      # Forward compatibility
> +      ...

```suggestion
```

I don't think we should have the ellipsis, because if we support an extra argument in the future, the old version shouldn't blindly accept and ignore such an attribute. Instead users should rightly get an error that the old version doesn't accept that attribute.
