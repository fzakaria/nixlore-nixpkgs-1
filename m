From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Wed, 04 Sep 2024 22:53:15 +0000
Message-ID: <334674.rc1744597686@nixpkgs.nixlore.dev>
In-Reply-To: <334674.rc1730336118@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev> <334674.rc1730336118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#discussion_r1744597686
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonvpn-gui/default.nix b/pkgs/applications/networking/protonvpn-gui/default.nix
> @@ -92,12 +94,14 @@ buildPythonApplication rec {
>    # Gets a segmentation fault after the widgets test
>    doCheck = false;
>  
> -  meta = with lib; {
> +  passthru.updateScript = nix-update-script { };
> +

Sorry, I noticed that python-update-libraries checks github releases but not tags.
That's why it did not update this package.

https://github.com/NixOS/nixpkgs/blob/3c799ef618f8a0ea383898b7e8877fcec4783988/pkgs/development/interpreters/python/update-python-libraries/update-python-libraries.py#L265-L267

I will fix this, but it's not a blocker.
