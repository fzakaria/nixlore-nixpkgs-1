From: "orvitpng" <orvitpng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polymc-unwrapped: init at 7.0, polymc: init at 7.0
Date: Wed, 16 Apr 2025 22:59:36 +0000
Message-ID: <369915.rc2047903624@nixpkgs.nixlore.dev>
In-Reply-To: <369915.rc2009001039@nixpkgs.nixlore.dev>
References: <369915@nixpkgs.nixlore.dev> <369915.rc2009001039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369915#discussion_r2047903624
X-GitHub-Login: orvitpng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  ] ++ lib.optional gamemodeSupport gamemode.dev;
> +
> +  hardeningEnable = lib.optionals stdenv.hostPlatform.isLinux [ "pie" ];
> +
> +  cmakeFlags =
> +    [
> +      (lib.cmakeFeature "Launcher_BUILD_PLATFORM" "nixpkgs")
> +      (lib.cmakeFeature "Launcher_QT_VERSION_MAJOR" (lib.versions.major kdePackages.qtbase.version))

At least on the legal end, while also not being a lawyer, I do have a fair enough background to provide some thought on this.

> [T]he Foundation could face legal trouble for hosting binaries for some packages through laws like the DMCA

Possible, but in this case pretty remote. There’s no "circumvention device" under 17 U.S.C. §1201 here; the launcher merely skips an account check, and Mojang itself serves the client archives over plain HTTP with zero authentication. The situations that actually slip into a gray zone are those where explicit reverse‑engineering comes into question (Switch emulators, AACS/CSS/BD+/ADE strippers, etc.). I’m not aware of any precedent where downstream packagers were hit for hosting anything of this nature.

So the real question is whether the cache ships anything that isn’t free and open source. And that isn't the case here, we’re just providing a launcher that pulls those files onto the user’s machine. I don’t see any DMCA problem for the Foundation.

On the notice point: flagging every package that might tick off a vendor would be a nightmare. By that logic we’d slap warnings on half of nixpkgs, think video players bundling `libdvdcss`, Calibre, and countless others. And no mainstream package manager does that. Since free software has never asked a conglomerate’s permission to hit its unsecured endpoints, I don’t think nixpkgs should start now.
