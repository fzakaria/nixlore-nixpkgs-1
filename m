From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: file desktop exec path
Date: Sun, 02 Jun 2024 19:32:58 +0000
Message-ID: <316498.rc1623639840@nixpkgs.nixlore.dev>
In-Reply-To: <316498.patch.7959272c13e3@nixpkgs.nixlore.dev>
References: <316498@nixpkgs.nixlore.dev> <316498.patch.7959272c13e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316498#discussion_r1623639840
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/session-desktop/default.nix b/pkgs/applications/networking/instant-messengers/session-desktop/default.nix
> @@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation {
>        name = "Session";
>        desktopName = "Session";
>        comment = "Onion routing based messenger";
> -      exec = "${appimage}/bin/session-desktop-${version}";
> +      exec = "session-desktop";

How about keeping the same structure as before? Something like this?

```suggestion
      exec = "${appimage}/bin/session-desktop";
```
