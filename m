From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant-custom-components.huawei_solar: init at 1.4.1
Date: Tue, 10 Dec 2024 21:18:08 +0000
Message-ID: <360835.rc1878869408@nixpkgs.nixlore.dev>
In-Reply-To: <360835.rc1865011795@nixpkgs.nixlore.dev>
References: <360835@nixpkgs.nixlore.dev> <360835.rc1865011795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360835#discussion_r1878869408
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/huawei_solar/package.nix b/pkgs/servers/home-assistant/custom-components/huawei_solar/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = "huawei_solar";
> +    rev = version;
> +    hash = "sha256-NQusnrXZOmRVVcX6a/GvwOeW62MrkypTG01+y+L6Ihs=";
> +  };
> +
> +  patchPhase = ''
> +    mkdir -p custom_components/huawei_solar && \
> +    find . -mindepth 1 -maxdepth 1 -not -name custom_components -exec mv -t custom_components/huawei_solar {} +'';

@mweinelt Yes, it should work fine. `custom_components/spook/integrations/spook_inverse` can be moved to `custom_components/spook_inverse`. After applying `remove-sub-integration-symlink-hack.patch`, Spook won't try to do anything with the `integrations` directory, so it can be removed completely.
