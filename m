From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: remove nested exec
Date: Sat, 07 Sep 2024 04:47:24 +0000
Message-ID: <340236.rc1747924769@nixpkgs.nixlore.dev>
In-Reply-To: <340236.rc1747893809@nixpkgs.nixlore.dev>
References: <340236@nixpkgs.nixlore.dev> <340236.rc1747893809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340236#discussion_r1747924769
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

`nix`'s seteuid appears to do the right thing: https://docs.rs/nix/latest/src/nix/unistd.rs.html#1487-1491, any non-zero syscall return value should return a `Result::Err`. I've changed our code to be more consistent with the perl script. Any failure to do any operation relating to user switching doesn't fail the entire stc program, it will just continue to the next user.
