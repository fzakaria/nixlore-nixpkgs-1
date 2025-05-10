From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] udev: select by config.withSystemd
Date: Sat, 10 May 2025 19:23:22 +0000
Message-ID: <405551.rc2083273869@nixpkgs.nixlore.dev>
In-Reply-To: <405551.rc2083248464@nixpkgs.nixlore.dev>
References: <405551@nixpkgs.nixlore.dev> <405551.rc2083248464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405551#discussion_r2083273869
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12076,7 +12076,11 @@ with pkgs;
>      withUkify = true;
>    };
>  
> -  udev = if lib.meta.availableOn stdenv.hostPlatform systemdLibs then systemdLibs else libudev-zero;
> +  udev =
> +    if (lib.meta.availableOn stdenv.hostPlatform systemdLibs) && (config.withSystemd or true) then

I agree with @winterqt. We can't just add a sneaky, undocumented `config` option here. Additionally, it can't be so weakly implemented. If we're going to have a `config.withSystemd`, then it should *ensure* that systemd is not used. i.e. It should be a change to `systemd/default.nix` that results in `lib.meta.availableOn` returning false no matter what when `config.withSystemd = false`. That way we don't give users a false sense of having disabled systemd when in fact it will easily creep into their closures. Instead they'll get justified eval errors. And of course by making it `availableOn == false`, that means we don't need to change this condition.
