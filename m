From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/coturn: set up sandboxing
Date: Mon, 14 Oct 2024 16:42:58 +0000
Message-ID: <348396.rc1799815044@nixpkgs.nixlore.dev>
In-Reply-To: <348396.rc1799754397@nixpkgs.nixlore.dev>
References: <348396@nixpkgs.nixlore.dev> <348396.rc1799754397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348396#discussion_r1799815044
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/coturn.nix b/nixos/modules/services/networking/coturn.nix
> @@ -341,25 +341,66 @@ in {
> [...]
> +            "AF_NETLINK"
> +            "AF_UNSPEC"
> +          ];
> +          RestrictNamespaces = true;
> +          RestrictRealtime = true;
> +          RestrictSUIDSGID = true;
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = [

If I remember correctly what I specify is

- an allowlist (`@system-service`)
- a blocklist (`~@privileged`) that removes items from the allowlist
- a list of exemptions, that are allowed even though they are in the blocklist

That should mean we allow neither already.

> If you specify both types of this option (i.e. allow-listing and deny-listing), the first encountered will take precedence and will dictate the default action (termination or approval of a system call). Then the next occurrences of this option will add or delete the listed system calls from the set of the filtered system calls, depending of its type and the default action. (For example, if you have started with an allow list rule for read() and write(), and right after it add a deny list rule for write(), then write() will be removed from the set.)

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#SystemCallFilter=
