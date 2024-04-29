From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-gtk-theme: 2023-06-20 -> 2024-04-28
Date: Mon, 29 Apr 2024 11:44:39 +0000
Message-ID: <307603.rc1582935732@nixpkgs.nixlore.dev>
In-Reply-To: <307603.patch.7a1aa5e1cadd@nixpkgs.nixlore.dev>
References: <307603@nixpkgs.nixlore.dev> <307603.patch.7a1aa5e1cadd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307603#discussion_r1582935732
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/fluent-gtk-theme/default.nix b/pkgs/data/themes/fluent-gtk-theme/default.nix
> @@ -74,4 +74,4 @@ stdenvNoCC.mkDerivation rec {
>      platforms = platforms.unix;
>      maintainers = [ maintainers.romildo ];

Remove `with lib;` and use the components explicitly when needed.
For this particular line:
```suggestion
    maintainers = with lib.maintainers; [ romildo ];
```

The rest can be prepended with `lib.`
