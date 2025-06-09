From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [bug] `protonmail-desktop`: segfault on open
Date: Mon, 09 Jun 2025 11:38:59 +0000
Message-ID: <365156.c2955539510@nixpkgs.nixlore.dev>
In-Reply-To: <365156@nixpkgs.nixlore.dev>
References: <365156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365156#issuecomment-2955539510
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's a quickfix:
> 
>   protonmail-desktop-fix = prev.protonmail-desktop.overrideAttrs (oldAttrs: {
>     postInstall =
>       (oldAttrs.postInstall or "")
>       + ''
>         sed -i \
>           's|^Exec=proton-mail %U$|Exec=env XDG_SESSION_TYPE=x11 proton-mail %U|' \
>           usr/share/applications/proton-mail.desktop
>       '';
>   });

You don't even need this. Just run it once with the env variable and then it works without it.
