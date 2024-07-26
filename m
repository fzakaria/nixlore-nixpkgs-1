From: "judgeNotFound" <judgeNotFound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepass-keeotp2: init at 1.5.9
Date: Fri, 26 Jul 2024 13:06:16 +0000
Message-ID: <278107.rc1693035849@nixpkgs.nixlore.dev>
In-Reply-To: <278107.patch.319b97cb9fa3@nixpkgs.nixlore.dev>
References: <278107@nixpkgs.nixlore.dev> <278107.patch.319b97cb9fa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278107#discussion_r1693035849
X-GitHub-Login: judgeNotFound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepass-plugins/keeotp2/default.nix b/pkgs/applications/misc/keepass-plugins/keeotp2/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +      url    = "https://github.com/tiuub/KeeOtp2/releases/download/v${version}/KeeOtp2.plgx";
> +      sha256 = "f5c797cea710e0cd170c47133d6144faa8d14b9c3d1e045da2d08c82682990c9";
> +    };
> +
> +    meta = with lib; {
> +      description = "KeeOtp2 is a plugin for KeePass. It provides a form to display one time passwords and is fully compatible with the built-in OTP function.";
> +      homepage    = "https://github.com/tiuub/KeeOtp2";
> +      platforms   = with lib.platforms; linux;

```suggestion
      platforms   = lib.platforms.linux;
```

You would also think about why this is the platform and then use the constraints by the used packages. For example, `keepass.meta.platforms` (takes away part of your responsibility).

Especially, I see that the plugin repo does not limit to Linux, and afaik also keepass doesn't.
