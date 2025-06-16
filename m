From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.shiboken2: reverse dependencies have to use python312
Date: Mon, 16 Jun 2025 22:54:45 +0000
Message-ID: <417345.c2978417611@nixpkgs.nixlore.dev>
In-Reply-To: <417345@nixpkgs.nixlore.dev>
References: <417345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417345#issuecomment-2978417611
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll go through the full list soon. The alternative is to "soft-pin":
> 
> ```nix
> pythonPackages' =
>     # lib.meta.availableOn does not respect meta.broken?
>     if python3Packages.shiboken2.meta.available then python3Packages else python312Packages;
> ```
> 
> See #416726 for source
> 
> A hard-pin on 3.12 seems fine, shiboken2 getting 3.13 support is _very_ unlikely. A soft-pin like this is an option, as that will then silently update python once shiboken updates.

The reason i went for a soft-pin was not because i assumed it would be fixed, but because i wanted to adhere to 

* https://github.com/NixOS/nixpkgs/pull/416728

Considering it's not merged yet means i don't consider it a blocker, but documenting these python312 pins would help when the time to drop python312 comes.
