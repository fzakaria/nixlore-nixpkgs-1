From: "e2r2fx" <e2r2fx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] expressvpn: fix daemon not able to modify resolv.conf
Date: Tue, 18 Mar 2025 02:29:20 +0000
Message-ID: <379943.rc2000024918@nixpkgs.nixlore.dev>
In-Reply-To: <379943.rc1994382737@nixpkgs.nixlore.dev>
References: <379943@nixpkgs.nixlore.dev> <379943.rc1994382737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379943#discussion_r2000024918
X-GitHub-Login: e2r2fx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/expressvpn/package.nix b/pkgs/by-name/ex/expressvpn/package.nix
> @@ -49,12 +49,21 @@ let
>    };
>  
>    expressvpndFHS = buildFHSEnv {
> -    inherit pname version;
> +    inherit version;
> +    pname = "expressvpnd";
>  
>      # When connected, it directly creates/deletes resolv.conf to change the DNS entries.

* Perhaps this can help clarify my point.
https://github.com/user-attachments/assets/7e71c4f8-f346-4d0b-b453-57388b281bbb

TLDW;
- mount exposes the system's resolv.conf file to the buildFHSEnv sandbox
- the copy loop does the actual updating of the file when the VPN client attempts a connection

The "A and B are the same file" situation holds true when the service starts, but the moment the client tells the daemon to connect, the daemon actually changes its sandboxed file (which then triggers the update of the system via inotify copy loop)
