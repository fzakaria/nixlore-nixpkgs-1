From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtaudio_6: init at 6.0.1
Date: Fri, 26 Apr 2024 16:06:45 +0000
Message-ID: <306946.rc1581244206@nixpkgs.nixlore.dev>
In-Reply-To: <306946.patch.15392f7b82af@nixpkgs.nixlore.dev>
References: <306946@nixpkgs.nixlore.dev> <306946.patch.15392f7b82af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306946#discussion_r1581244206
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtaudio_6/package.nix b/pkgs/by-name/rt/rtaudio_6/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  buildInputs = lib.optional alsaSupport alsa-lib
> +    ++ lib.optional pulseaudioSupport libpulseaudio
> +    ++ lib.optional jackSupport jack
> +    ++ lib.optional coreaudioSupport CoreAudio;
> +
> +  cmakeFlags = [
> +    "-DRTAUDIO_API_ALSA=${if alsaSupport then "ON" else "OFF"}"

could be simplified a lot / be less error-prone with the cmake functions in `lib`

```suggestion
    (lib.cmakeBool "RTAUDIO_API_ALSA" alsaSupport)
```

same with the others
