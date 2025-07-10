From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] switch-to-configuration: bump deps and add more logging
Date: Thu, 10 Jul 2025 17:00:55 +0000
Message-ID: <422798.rc2198254349@nixpkgs.nixlore.dev>
In-Reply-To: <422798.patch.c776e574d4da@nixpkgs.nixlore.dev>
References: <422798@nixpkgs.nixlore.dev> <422798.patch.c776e574d4da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422798#discussion_r2198254349
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
> @@ -1866,10 +1895,17 @@ won't take effect until you reboot the system.
> [...]
>      // messages on the bus.
> -    while dbus_conn
> -        .process(Duration::from_millis(250))
> -        .unwrap_or_default()
> -    {}
> +    let mut waited = Duration::from_millis(0);
> +    let wait_interval = Duration::from_millis(250);
> +    let max_wait = Duration::from_secs(90);

I see you introduced a timeout, which probably also warrants a seperate commit.
