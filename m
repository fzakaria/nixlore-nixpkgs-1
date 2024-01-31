From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systembus-notify: fix dbus connection failure
Date: Wed, 31 Jan 2024 10:53:32 +0000
Message-ID: <280054.rc1472651009@nixpkgs.nixlore.dev>
In-Reply-To: <280054.patch.6016aed621da@nixpkgs.nixlore.dev>
References: <280054@nixpkgs.nixlore.dev> <280054.patch.6016aed621da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280054#discussion_r1472651009
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/systembus-notify/default.nix b/pkgs/applications/misc/systembus-notify/default.nix
> @@ -17,7 +17,9 @@ let
>        Type = "exec";
>        ExecStart = "@out@/bin/systembus-notify";
>        PrivateTmp = true;
> -      ProtectHome = true;
> +      # NB. We cannot `ProtectHome`, or it would block session dbus access.
> +      InaccessiblePaths = "/home";

Should this include `/root` as well? [The man page](https://www.freedesktop.org/software/systemd/man/255/systemd.exec.html) says that is included when `true`.
