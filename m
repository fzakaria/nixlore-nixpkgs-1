From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: remove nested exec
Date: Sat, 07 Sep 2024 11:31:15 +0000
Message-ID: <340236.rc1748055756@nixpkgs.nixlore.dev>
In-Reply-To: <340236.rc1747893809@nixpkgs.nixlore.dev>
References: <340236@nixpkgs.nixlore.dev> <340236.rc1747893809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340236#discussion_r1748055756
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1662,30 +1651,45 @@ won't take effect until you reboot the system.
> [...]
> +                    "unix:path={}",
> +                    dbus_socket_path.to_str().with_context(|| format!(
> +                        "Invalid UTF-8 in DBus socket path {}",
> +                        dbus_socket_path.display()
> +                    ))?
> +                );
> +
> +                seteuid(uid.into()).with_context(|| format!("Failed to seteuid to {}", uid))?;

I do believe that failing to switch back to EUID 0 should cause the program to panic though, just on the grounds that we don’t want to execute the rest of the program in a weird unknown state that isn’t going to work.
