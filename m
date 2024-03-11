From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: takes `passthru` and enhance overriding
Date: Mon, 11 Mar 2024 15:09:19 +0000
Message-ID: <294329.rc1519885429@nixpkgs.nixlore.dev>
In-Reply-To: <294329.patch.4aff9247be8c@nixpkgs.nixlore.dev>
References: <294329@nixpkgs.nixlore.dev> <294329.patch.4aff9247be8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294329#discussion_r1519885429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -53,16 +57,19 @@ let
> [...]
>    ) // privateAttrs // passthruAttrs // { inherit name; };
>  in
>  
> -fetcher fetcherArgs // { meta = newMeta; inherit rev owner repo; }
> +(fetcher fetcherArgs).overrideAttrs (finalAttrs: previousAttrs: {
> +  meta = newMeta;
> +})
>  )

```suggestion
}))
```
