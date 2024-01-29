From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pa-notify: init at 1.5.0
Date: Mon, 29 Jan 2024 23:47:55 +0000
Message-ID: <284867.rc1470378813@nixpkgs.nixlore.dev>
In-Reply-To: <284867.patch.4de6f32046c9@nixpkgs.nixlore.dev>
References: <284867@nixpkgs.nixlore.dev> <284867.patch.4de6f32046c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284867#discussion_r1470378813
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pa-notify/package.nix b/pkgs/by-name/pa/pa-notify/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = {
> +    homepage = "https://github.com/ikrivosheev/pa-notify";
> +    description = "PulseAudio or PipeWire volume notification";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = with lib.maintainers; [ juancmuller ];
> +    mainProgram = "pa-notify";
> +    platforms = lib.platforms.unix;
> +  };

`with lib;` is preferred for the `meta` attribute, and since licenses rarely change, we don't need to use an array for that.

```suggestion
  meta = with lib; {
    homepage = "https://github.com/ikrivosheev/pa-notify";
    description = "PulseAudio or PipeWire volume notification";
    license = licenses.mit;
    maintainers = with maintainers; [ juancmuller ];
    mainProgram = "pa-notify";
    platforms = platforms.unix;
  };
```
