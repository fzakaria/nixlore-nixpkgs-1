From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: remove nested exec
Date: Sat, 07 Sep 2024 03:57:08 +0000
Message-ID: <340236.rc1747898694@nixpkgs.nixlore.dev>
In-Reply-To: <340236.rc1747893809@nixpkgs.nixlore.dev>
References: <340236@nixpkgs.nixlore.dev> <340236.rc1747893809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340236#discussion_r1747898694
X-GitHub-Login: jmbaur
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

Which, to be fair, is inconsistent with the perl script. https://github.com/jmbaur/nixpkgs/blob/212e3ccc5367b5933335fa2c8e33e53e8cd03571/nixos/modules/system/activation/switch-to-configuration.pl#L892 does not cause the program to exit if any bit of what's going on there fails, so we should probably do the same. Agreed?
