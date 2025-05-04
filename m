From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide `key` attribute for anonymous modules created with mkRemovedOptionModule and mkRenamedOptionModule
Date: Sun, 04 May 2025 11:52:34 +0000
Message-ID: <398456.c2849172530@nixpkgs.nixlore.dev>
In-Reply-To: <398456@nixpkgs.nixlore.dev>
References: <398456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398456#issuecomment-2849172530
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> disabledModules = [
>     { key = "removedOptionModule#boot_loader_raspberryPi"; }
>   ];
> ```

I believe it's possible to use:

> ```nix
> disabledModules = [
>     (mkRemovedOptionModule ["boot" "loader" "raspberryPi"])
>   ];
> ```
