From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upower: Upgrade to 1.90.6 and extend CriticalPowerActions
Date: Tue, 10 Sep 2024 22:10:32 +0000
Message-ID: <341086.rc1752805795@nixpkgs.nixlore.dev>
In-Reply-To: <341086.r2293850803@nixpkgs.nixlore.dev>
References: <341086@nixpkgs.nixlore.dev> <341086.r2293850803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341086#discussion_r1752805795
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
> @@ -80,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      libgudev
>      libusb1
> +    polkit

Looking at the diff, https://gitlab.freedesktop.org/upower/upower/-/commit/0c9ba8048fd38567aa1292f3760fbff48904c3ca sets `POLKIT_ACTIONDIR` define but it does not look like it is currently used? If not, that should not be an issue.
