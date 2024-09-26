From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud30: init at 30.0.0; nextcloud30Packages: init
Date: Thu, 26 Sep 2024 20:50:09 +0000
Message-ID: <342521.rc1777718467@nixpkgs.nixlore.dev>
In-Reply-To: <342521.rc1769542487@nixpkgs.nixlore.dev>
References: <342521@nixpkgs.nixlore.dev> <342521.rc1769542487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342521#discussion_r1777718467
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -862,7 +862,8 @@ in {
>                `pkgs.nextcloud`.
>              ''
>            else if versionOlder stateVersion "24.05" then nextcloud27
> -          else nextcloud29
> +          else if versionOlder stateVersion "24.11" then nextcloud28
> +          else nextcloud30

Wait no, I'm stupid :facepalm: 

This now gives `nextcloud30` for stateVersion 24.05 which seems wrong.
My assumption above was that we have nc27 for 24.05 and unstable can move one major forward.

So what we actually need here is

```nix
if versionOlder stateVersion "24.05" then nextcloud27  # if stateVersion is 23.11 or older, try nextcloud27
else if versionOlder stateVersion "24.11" then nextcloud29 # if stateVersion is 24.05, try nextcloud nextcloud29 (as it is currently)
else nextcloud30 #(for 24.11) 
```

Perhaps we should rephrase the `versionOlder` to `==` where appropriate.

Phew. Sorry.

Perhaps we should just kill the `stateVersion` part here. The recommendation has been to set it on your own for four years now.
