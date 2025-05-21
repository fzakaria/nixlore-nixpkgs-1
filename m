From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limine: add support for secure boot through sbctl
Date: Wed, 21 May 2025 08:02:40 +0000
Message-ID: <408387.rc2099634892@nixpkgs.nixlore.dev>
In-Reply-To: <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
References: <408387@nixpkgs.nixlore.dev> <408387.patch.d0960e7adda2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408387#discussion_r2099634892
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
> @@ -47,6 +50,40 @@ in
> [...]
> +        To create keys use {command}`sbctl create-keys`.
> +
> +        To enroll them first reset secure boot to "Setup Mode". This is device specific.
> +        Then enroll them using {command}`sbctl enroll-keys -m`.
> +
> +        You can now rebuild your system with this option enabled.
> +
> +        Afterwards turn setup mode off and enable secure boot.

```suggestion
        Whether to sign the limine binary with sbctl for secure boot setups.
        
        This requires you to already have generated the keys and enrolled them with {command}`sbctl`.
        
        To create keys use {command}`sbctl create-keys`.

        To enroll them first reset secure boot to "Setup Mode". This is device specific.
        Then enroll them using {command}`sbctl enroll-keys -m`.

        You can now rebuild your system with this option enabled.

        Afterwards turn setup mode off and enable secure boot.
```

AFAIK I did the full command with:
```
 sudo sbctl enroll-keys --microsoft --firmware-builtin --tpm-eventlog
```
 
 when setting up lanzaboote, but I suppose only passing microsoft flag (-m) is enough.
