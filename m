From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] telegram-desktop: 7.4.4 -> 7.5.3
Date: Sat, 05 Dec 2026 23:06:47 +0000
Message-ID: <595331.rc4813878147@nixpkgs.nixlore.dev>
In-Reply-To: <595331.patch.2526a09cd01a@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev> <595331.patch.2526a09cd01a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331#discussion_r4813878147
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205230647.ToBzpKLKD8cw4MQmpj5w0I9_BP7j2QcXq65k4tFeQmQ@z>

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
> @@ -92,7 +94,9 @@ stdenv.mkDerivation {
>      apple-sdk_15
>    ];
>  
> -  passthru.updateScript = unstableGitUpdater { };
> +  passthru.updateScript = unstableGitUpdater {

If there's an updater that could get a commit from a yaml file, getting it from tdesktop's snapcraft.yaml should provide better results, that's what flatpak package does.
