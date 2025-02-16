From: "AdamSutch" <AdamSutch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus.ui: 0.7 -> incus-0.14.6, rename to incus-ui-canonical
Date: Sun, 16 Feb 2025 13:50:25 +0000
Message-ID: <382440.rc1957331688@nixpkgs.nixlore.dev>
In-Reply-To: <382440.rc1957317746@nixpkgs.nixlore.dev>
References: <382440@nixpkgs.nixlore.dev> <382440.rc1957317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382440#discussion_r1957331688
X-GitHub-Login: AdamSutch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/ui.nix b/pkgs/by-name/in/incus/ui.nix
> @@ -12,32 +12,28 @@
> [...]
>    };
>  
>    patchPhase = ''
> -    for p in $zabbly/patches/ui-canonical*patch; do
> -      echo "applying patch $p"
> -      git apply -p1 "$p"
> -    done
>      sed -i -f "$zabbly/patches/ui-canonical-renames.sed" src/*/*.ts* src/*/*/*.ts* src/*/*/*/*.ts*

Some places in the repo still have "LXD" and that sed is still used to rename it.
I don't know why it wasn't changed upstream.
The tiny bit of code from the sed could be copied into this module and we could remove the need for zabbly/incus?
I saw it as lower maintenance to leave it in, that way if it changes upstream, future updates don't need to go looking for the new, needed modifications.
![image](https://github.com/user-attachments/assets/95354a5b-fa26-4083-beb5-e085e4b050fd)
![image](https://github.com/user-attachments/assets/f9b16275-c534-49be-98e5-5203816f0e67)
