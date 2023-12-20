From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psychopy: init at 2023.2.4
Date: Wed, 20 Dec 2023 17:28:16 +0000
Message-ID: <274862.rc1432995974@nixpkgs.nixlore.dev>
In-Reply-To: <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
References: <274862@nixpkgs.nixlore.dev> <274862.patch.093b655f4c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274862#discussion_r1432995974
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psychtoolbox/default.nix b/pkgs/development/python-modules/psychtoolbox/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  postPatch = ''
> +    echo $C_INCLUDE_PATH
> +    substituteInPlace PsychSourceGL/Source/Linux/Base/gamemode_client.h \
> +      --replace "libgamemode.so.0" "${gamemode.lib}/lib/libgamemode.so"
> +    substituteInPlace PsychSourceGL/Source/Common/Screen/PsychWindowSupport.c \
> +      --replace "libusb-1.0.so.0" "${libusb}/lib/libusb-1.0.so.0"
> +  '';
> +}

For Python packages, please either properly enable the tests e.g. by adding `pytestCheckHook` to `nativeCheckInputs` or explicitly disabling them with some explanation in comment.
