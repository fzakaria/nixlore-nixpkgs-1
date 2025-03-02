From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Sun, 02 Mar 2025 15:34:40 +0000
Message-ID: <386368.rc1976655334@nixpkgs.nixlore.dev>
In-Reply-To: <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev> <386368.patch.12779dc09152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#discussion_r1976655334
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -598,6 +598,7 @@ in {
>    lightdm = handleTest ./lightdm.nix {};
>    lighttpd = handleTest ./lighttpd.nix {};
>    limesurvey = handleTest ./limesurvey.nix {};
> +  limine = handleTest ./limine { inherit recurseIntoAttrs runTest; };

Very minor nitpick, this seems to be more common in this file:
```suggestion
  limine = pkgs.recurseIntoAttrs (handleTest ./limine {});
```
