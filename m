From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: fix systemd service (closes #291608)
Date: Mon, 04 Mar 2024 10:24:36 +0000
Message-ID: <291642.rc1510933058@nixpkgs.nixlore.dev>
In-Reply-To: <291642.rc1510293072@nixpkgs.nixlore.dev>
References: <291642@nixpkgs.nixlore.dev> <291642.rc1510293072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291642#discussion_r1510933058
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedriver/package.nix b/pkgs/by-name/on/onedriver/package.nix
> @@ -40,13 +40,18 @@ buildGoModule {
> [...]
>  
>      substituteInPlace $out/share/applications/onedriver.desktop \
>        --replace "/usr/bin/onedriver-launcher" "$out/bin/onedriver-launcher" \
>        --replace "/usr/share/icons" "$out/share/icons"
> +
> +    substituteInPlace $out/lib/systemd/user/onedriver@.service \
> +      --replace "/usr/bin/onedriver" "$out/bin/onedriver" \
> +      --replace "/usr/bin/fusermount" "${fuse}/bin/fusermount"

> One explanation I can imagine is the following:
> 
> * the executable always unmounts itself cleanly
> * ExecStartStop is only there for unclean shutdown
> 
> To test this theory, you can go back to the previous state, kill the service, and have a look at `systemctl status --user`, it should tell you whether fusermount succeeded. (or look at the logs in `journalctl --user -u theunit.service`)

Mystery solved, you were right: the executable unmounts itself cleanly when using the UI (it does not go through fusermount) and the fusermount is there only for unclean shutdown. Which basically means that if I kill the service abruptly, the drive will stay in an unclean state and therefore become unusable. Using the wrapper everything works properly.

I won't revert my commit then, since this is the behavior we want! Thanks a lot for your help and for your investigation on this, I learned something new :)
