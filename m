From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 19:17:31 +0000
Message-ID: <405551.rc2083272877@nixpkgs.nixlore.dev>
In-Reply-To: <405551.patch.d882504d0acf@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.patch.d882504d0acf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083272877
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
> @@ -15,11 +15,17 @@
>    python3,
>    replaceVars,
>    systemdMinimal,
> +  udev,
>    usbutils,
>    vala,
>    which,
> +  withSystemd ? udev.passthru.features.withSystemd,

I don't think this should be an argument to the package. I think it's a matter of fact whether this works with the `libudev` implementation or not, and there's no reason to allow overrides to change that.
