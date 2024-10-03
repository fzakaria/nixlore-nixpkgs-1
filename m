From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 23:44:40 +0000
Message-ID: <346043.rc1786946520@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.4624bd7959a6@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.4624bd7959a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786946520
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  mesonFlags = [
> +    # Even though adv_cmds is built with a newer SDK, the default SDK is still the deployment target.
> +    # Don’t built packages that use newer APIs unnecessarily.
> +    (lib.mesonOption "sdk_version" (lib.getVersion apple-sdk))
> +  ];
> +
> +  postBuild = ''
> +    # Build the locales TODO

I haven’t noticed any issues, but that doesn’t mean they aren’t there. If I had a few days notice before the next staging-next, I could vendor a copy of the old version to build the locale data.
