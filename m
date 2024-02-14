From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adwsteamgtk: init at 0.6.9
Date: Wed, 14 Feb 2024 02:10:11 +0000
Message-ID: <280103.rc1488804325@nixpkgs.nixlore.dev>
In-Reply-To: <280103.patch.4e949b80155c@nixpkgs.nixlore.dev>
References: <280103@nixpkgs.nixlore.dev> <280103.patch.4e949b80155c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280103#discussion_r1488804325
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adwsteamgtk/package.nix b/pkgs/by-name/ad/adwsteamgtk/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    ninja
> +    wrapGAppsHook
> +  ];
> +
> +  propagatedBuildInputs = [
> +    python3Packages.packaging
> +    python3Packages.pygobject3
> +  ];

Overall lgtm, just a minor suggestion so we stay DRY (don't repeat yourself).
```suggestion
  propagatedBuildInputs = with python3Packages; [
    packaging
    pygobject3
  ];
```
