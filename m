From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.7 -> 2.0.0
Date: Sun, 24 Nov 2024 09:46:36 +0000
Message-ID: <358333.rc1855407826@nixpkgs.nixlore.dev>
In-Reply-To: <358333.patch.58bde2c4687a@nixpkgs.nixlore.dev>
References: <358333@nixpkgs.nixlore.dev> <358333.patch.58bde2c4687a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358333#discussion_r1855407826
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
> @@ -3,38 +3,38 @@
> [...]
>      OPENSSL_NO_VENDOR = 1;
>    };
>  
>    postPatch = ''
>      substituteInPlace $cargoDepsCopy/libappindicator-sys-*/src/lib.rs \
> -      --replace "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
> +      --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
> +

Should we patch https://github.com/zzzgydi/sysproxy-rs/blob/45fffb0cdddb7c2d0ce30300dd72a934bb458c09/src/linux.rs#L231?
