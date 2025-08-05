From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vboot_reference: 135.16209 -> 143.16463; refactor; build with flashrom; rename to vboot-utils
Date: Tue, 05 Aug 2025 12:00:33 +0000
Message-ID: <418036.rc2254132892@nixpkgs.nixlore.dev>
In-Reply-To: <418036.patch.e3115a58eefa@nixpkgs.nixlore.dev>
References: <418036@nixpkgs.nixlore.dev> <418036.patch.e3115a58eefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418036#discussion_r2254132892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vb/vboot-utils/package.nix b/pkgs/by-name/vb/vboot-utils/package.nix
> @@ -3,36 +3,62 @@
> [...]
>      url = "https://chromium.googlesource.com/chromiumos/platform/vboot_reference";
> -    rev = "1a1cb5c9a38030a5868e2aaad295c68432c680fd"; # refs/heads/release-R111-15329.B
> -    sha256 = "sha256-56/hqqFiKHw0/ah0D20U1ueIU2iq8I4Wn5DiEWxB9qA=";
> +    hash = "sha256-yW4g0bLeRByGv4UMyyd2nGN+x/WdlW8Yz9KZmfwVr4g=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  flashrom_chromeos = flashrom.overrideAttrs (_prev: {

We should probably put this into a let in to not add it to the build env
