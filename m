From: "thillux" <thillux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wpa_supplicant/hostapd: 2.10 -> 2.11
Date: Sat, 27 Jul 2024 16:28:15 +0000
Message-ID: <330386.rc1693983998@nixpkgs.nixlore.dev>
In-Reply-To: <330386.rc1693963694@nixpkgs.nixlore.dev>
References: <330386@nixpkgs.nixlore.dev> <330386.rc1693963694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330386#discussion_r1693983998
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
> @@ -3,28 +3,19 @@
> [...]
>  
> -  patches = [
> -    # Fix a bug when using two config files
> -    ./Use-unique-IDs-for-networks-and-credentials.patch
> -  ] ++ lib.optionals readOnlyModeSSIDs [
> -    # Allow read-only networks
> -    ./0001-Implement-read-only-mode-for-ssids.patch
> -  ];

Yes, both are upstream:
- unique IDs: http://w1.fi/cgit/hostap/commit/?id=0adc67612dab5a81088a832b1fd9629d3a2cada8
- read only mode for ssids: http://w1.fi/cgit/hostap/commit/?id=d8d2b3a338a18e5f3f5ef82b7279b7c082633f94
