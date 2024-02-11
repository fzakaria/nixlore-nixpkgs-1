From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: unstable-2024-02-03 -> 1.2.3-unstable-2024-02-11
Date: Sun, 11 Feb 2024 21:30:00 +0000
Message-ID: <288093.rc1485668294@nixpkgs.nixlore.dev>
In-Reply-To: <288093.patch.1d5f9ae48641@nixpkgs.nixlore.dev>
References: <288093@nixpkgs.nixlore.dev> <288093.patch.1d5f9ae48641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288093#discussion_r1485668294
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
> @@ -134,8 +139,12 @@ in flutter313.buildFlutterApplication rec {
>      xdotool
>    ];
>  
> -  postPatch = ''
> +  prePatch = ''
>      chmod -R +w ..
> +  '';
> +  patchFlags = "-p1 -d ..";

```suggestion
  patchFlags = [ "-p1" "-d" ".." ];
```
that should be an array
