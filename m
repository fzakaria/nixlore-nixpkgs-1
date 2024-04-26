From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtaudio_6: init at 6.0.1
Date: Fri, 26 Apr 2024 16:10:06 +0000
Message-ID: <306946.rc1581247969@nixpkgs.nixlore.dev>
In-Reply-To: <306946.patch.15392f7b82af@nixpkgs.nixlore.dev>
References: <306946@nixpkgs.nixlore.dev> <306946.patch.15392f7b82af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306946#discussion_r1581247969
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtaudio_6/package.nix b/pkgs/by-name/rt/rtaudio_6/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  cmakeFlags = [
> +    "-DRTAUDIO_API_ALSA=${if alsaSupport then "ON" else "OFF"}"
> +    "-DRTAUDIO_API_PULSE=${if pulseaudioSupport then "ON" else "OFF"}"
> +    "-DRTAUDIO_API_JACK=${if jackSupport then "ON" else "OFF"}"
> +    "-DRTAUDIO_API_CORE=${if coreaudioSupport then "ON" else "OFF"}"
> +  ];
> +
> +  meta = with lib; {

```suggestion
  meta = {
```

tracking issue: #292468
