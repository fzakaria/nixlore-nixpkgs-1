From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] protonvpn-gui: 4.3.0 -> 4.4.4
Date: Sun, 25 Aug 2024 13:09:31 +0000
Message-ID: <334674.rc1730336118@nixpkgs.nixlore.dev>
In-Reply-To: <334674.patch.301d342dca3d@nixpkgs.nixlore.dev>
References: <334674@nixpkgs.nixlore.dev> <334674.patch.301d342dca3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334674#discussion_r1730336118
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

```suggestion
```
We don't need to set such a simple update-script because the python builder has its own update-script.
Please apply to all other changes.
https://github.com/NixOS/nixpkgs/blob/00f536f650269d876d5a7c8dcc8bb567ee4df233/pkgs/development/interpreters/python/mk-python-derivation.nix#L218-L224
