From: "xytovl" <xytovl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: 0.19 -> 0.22
Date: Fri, 06 Dec 2024 22:30:36 +0000
Message-ID: <350069.rc1874066768@nixpkgs.nixlore.dev>
In-Reply-To: <350069.patch.87ae7fe2470d@nixpkgs.nixlore.dev>
References: <350069@nixpkgs.nixlore.dev> <350069.patch.87ae7fe2470d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350069#discussion_r1874066768
X-GitHub-Login: xytovl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -85,62 +117,121 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    (lib.cmakeBool "WIVRN_USE_SYSTEMD" true)
>      (lib.cmakeBool "WIVRN_USE_PIPEWIRE" true)
>      (lib.cmakeBool "WIVRN_USE_PULSEAUDIO" true)
> +    (lib.cmakeBool "WIVRN_FEATURE_STEAMVR_LIGHTHOUSE" true)
>      (lib.cmakeBool "WIVRN_BUILD_CLIENT" false)
> +    (lib.cmakeBool "WIVRN_BUILD_DASHBOARD" true)
> +    (lib.cmakeBool "WIVRN_CHECK_CAPSYSNICE" false)
>      (lib.cmakeBool "WIVRN_OPENXR_INSTALL_ABSOLUTE_RUNTIME_PATH" true)

This is now `-DWIVRN_OPENXR_MANIFEST_TYPE=absolute` since https://github.com/WiVRn/WiVRn/commit/d7a1012e480e7f7e9852466263de83250f0d35bd
