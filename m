From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.volvo_cars: init at 1.5.1
Date: Mon, 21 Apr 2025 16:52:31 +0000
Message-ID: <400542.rc2052707786@nixpkgs.nixlore.dev>
In-Reply-To: <400542.patch.d6c52547f8fd@nixpkgs.nixlore.dev>
References: <400542@nixpkgs.nixlore.dev> <400542.patch.d6c52547f8fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400542#discussion_r2052707786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/thomasddn/ha-volvo-cars/releases/tag/${src.tag}";
> +    homepage = "https://github.com/thomasddn/ha-volvo-cars";
> +    description = "Volvo Cars Home Assistant integration";
> +    maintainers = with maintainers; [ seberm ];
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Only;
```

`licenses.gpl3` is deprecated, since gpl3 can either be only gpl3 or gpl3 and later versions.
