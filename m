From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feishin: fix darwin builds
Date: Tue, 30 Apr 2024 06:19:15 +0000
Message-ID: <305344.rc1584188749@nixpkgs.nixlore.dev>
In-Reply-To: <305344.patch.5124a8dbc45e@nixpkgs.nixlore.dev>
References: <305344@nixpkgs.nixlore.dev> <305344.patch.5124a8dbc45e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305344#discussion_r1584188749
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/feishin/default.nix b/pkgs/applications/audio/feishin/default.nix
> @@ -123,8 +151,11 @@ buildNpmPackage {
>      changelog = "https://github.com/jeffvli/feishin/releases/tag/v${version}";
>      sourceProvenance = with sourceTypes; [ fromSource ];
>      license = licenses.gpl3Plus;
> -    platforms = platforms.unix;
> +    inherit (electron.meta) platforms;

```suggestion
    platforms = platforms.unix;
```

Looks like this caused the `8.has: clean-up` label. I guess `electron.meta` doesn't contain darwin when evaluated on x86_64-linux.
