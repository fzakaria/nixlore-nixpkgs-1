From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: remove nested exec
Date: Sat, 07 Sep 2024 16:37:11 +0000
Message-ID: <340236.rc1748632688@nixpkgs.nixlore.dev>
In-Reply-To: <340236.rc1747893809@nixpkgs.nixlore.dev>
References: <340236@nixpkgs.nixlore.dev> <340236.rc1747893809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340236#discussion_r1748632688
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

What was the concern with `__NIXOS_SWITCH_TO_CONFIGURATION_PARENT_EXE`? On a technical level I don't see a difference between creating a child process that calls /proc/self/exe that conditions it's behavior on its environment versus calling /some/other/program that has the same behavior.
