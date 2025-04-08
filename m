From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop-source: build ringrtc & webrtc from source
Date: Tue, 08 Apr 2025 16:40:06 +0000
Message-ID: <397112.rc2033613334@nixpkgs.nixlore.dev>
In-Reply-To: <397112.patch.b7a194413f76@nixpkgs.nixlore.dev>
References: <397112@nixpkgs.nixlore.dev> <397112.patch.b7a194413f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397112#discussion_r2033613334
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop-source/ringrtc.nix b/pkgs/by-name/si/signal-desktop-source/ringrtc.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/signalapp/ringrtc";
> +    description = "RingRTC library used by Signal";
> +    license = lib.licenses.agpl3Only;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    platforms = lib.platforms.unix;

The shell script at <https://github.com/signalapp/ringrtc/blob/main/bin/build-electron> suggests that only `linux`, `darwin`, and `windows` are supported.
