From: "baileylu121" <baileylu121@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulsemeeter: init at 1.2.14
Date: Sun, 08 Jun 2025 20:55:21 +0000
Message-ID: <415035.rc2134824855@nixpkgs.nixlore.dev>
In-Reply-To: <415035.patch.9b1400ac9990@nixpkgs.nixlore.dev>
References: <415035@nixpkgs.nixlore.dev> <415035.patch.9b1400ac9990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415035#discussion_r2134824855
X-GitHub-Login: baileylu121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsemeeter/package.nix b/pkgs/by-name/pu/pulsemeeter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    libappindicator
> +    libpulseaudio
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
> +  ];
> +

Consider including a package test with `passthru.tests` - if `pulsemeeter` has a version flag an easy one is [`testVersion`](https://ryantm.github.io/nixpkgs/builders/testers/#tester-testVersion)
