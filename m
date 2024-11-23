From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gkraken,nixos/gkraken: Drop
Date: Sat, 23 Nov 2024 13:32:20 +0000
Message-ID: <358200.rc1855195274@nixpkgs.nixlore.dev>
In-Reply-To: <358200.patch.ee25f3700313@nixpkgs.nixlore.dev>
References: <358200@nixpkgs.nixlore.dev> <358200.patch.ee25f3700313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358200#discussion_r1855195274
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -33,6 +33,7 @@ in
>        systemd-logind API). Instead of using the module you can now
>        simply add the brightnessctl package to environment.systemPackages.
>      '')
> +    (mkRemovedOptionModule [ "hardware" "gkraken" "enable" ] "gkraken was deprecated by coolercontrol and thus removed from nixpkgs.")

```suggestion
    (mkRemovedOptionModule [ "hardware" "gkraken" "enable" ] ''
      gkraken was deprecated by coolercontrol and thus removed from nixpkgs.
      Consider using programs.coolercontrol instead.
     '')
```
