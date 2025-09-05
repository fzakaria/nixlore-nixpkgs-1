From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {nixos/,}cockpit: add branding + small fixes
Date: Fri, 05 Sep 2025 17:53:52 +0000
Message-ID: <413033.rc2325713627@nixpkgs.nixlore.dev>
In-Reply-To: <413033.rc2325361232@nixpkgs.nixlore.dev>
References: <413033@nixpkgs.nixlore.dev> <413033.rc2325361232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413033#discussion_r2325713627
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit/package.nix b/pkgs/by-name/co/cockpit/package.nix
> @@ -37,6 +37,9 @@
>    systemd,
>    udev,
>    xmlto,
> +
> +  withBranding ? true,
> +  nixos-icons ? null,

It was enabled by default, with a fallback to null if it was not set. But I agree it was kind of confusing, sorry. I added a comment explaining it and removed the `? null` since it doesn't really do anything (the input is not used either way if `withBranding` is false).
