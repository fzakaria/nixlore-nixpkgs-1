From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: remove nested exec
Date: Sat, 07 Sep 2024 16:42:04 +0000
Message-ID: <340236.rc1748644844@nixpkgs.nixlore.dev>
In-Reply-To: <340236.rc1747893809@nixpkgs.nixlore.dev>
References: <340236@nixpkgs.nixlore.dev> <340236.rc1747893809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340236#discussion_r1748644844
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

We wouldn’t have to have any kind of environment variable guard for incorrect usage or conditionalize a simple UID check on it. We can just call out to a program that does its specific job and nothing else. Which makes sense, since the two code‐paths are entirely disjoint. It would also avoid depending on `/proc`, although that’s… marginal.

Just taking a `--do-user-activation-no-really-trust-me` argument or similar rather than looking at the UID would accomplish the same with less bureaucracy than currently, too. But doing it this way would also help make the file less big, so it might be a good idea in general.
