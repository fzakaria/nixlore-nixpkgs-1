From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: easier build patching
Date: Mon, 20 Nov 2023 10:26:08 +0000
Message-ID: <268551.rc1398979243@nixpkgs.nixlore.dev>
In-Reply-To: <268551.patch.1d47cfbf65c5@nixpkgs.nixlore.dev>
References: <268551@nixpkgs.nixlore.dev> <268551.patch.1d47cfbf65c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268551#discussion_r1398979243
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/update.sh b/pkgs/servers/mastodon/update.sh
> @@ -94,7 +94,7 @@ in
>        rev = "v\${version}";
>        hash = "$HASH";
>      };
> -    patches = [$PATCHES];
> +    inherit patches;

```suggestion
    patches = patches ++ [ $PATCHES];
```

The update script is capable of taking patches as arguments. To me this functionality is overkill, but let's not break that for now.
