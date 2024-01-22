From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Mon, 22 Jan 2024 11:26:10 +0000
Message-ID: <282034.rc1461724345@nixpkgs.nixlore.dev>
In-Reply-To: <282034.patch.67646d04331e@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev> <282034.patch.67646d04331e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#discussion_r1461724345
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix
> @@ -46,6 +52,24 @@ stdenv.mkDerivation rec {
> [...]
> +    wrapProgram $dev/bin/pmixcc \
> +      --set PMIX_INCLUDEDIR $dev/include \
> +      --set PMIX_PKGDATADIR $dev/share/pmix
> +  '';
> +
> +  postFixup = ''
> +    remove-references-to -t $dev $(readlink -f $out/lib/libpmix.so)
> +

```
❯ strings pmix/lib/libpmix.so | grep eeeeeeeeeeeeeeeee
/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-pmix-5.0.1-dev/include
```

We'll need to find out (and document)

1. What are the implications of masking out this path
2. How do we detect if in future upstream adds more references to `$dev` and we start silently masking them out too
