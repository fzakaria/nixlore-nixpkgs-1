From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-verge-rev: 1.7.5 -> 1.7.7; clash-verge-rev: build from source; clash-verge-rev: add bot-wxt1221 as maintainers;
Date: Sat, 24 Aug 2024 04:08:45 +0000
Message-ID: <335998.rc1729715536@nixpkgs.nixlore.dev>
In-Reply-To: <335998.rc1728850384@nixpkgs.nixlore.dev>
References: <335998@nixpkgs.nixlore.dev> <335998.rc1728850384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335998#discussion_r1729715536
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
> @@ -1,66 +1,133 @@
> [...]
> +
> +    mkdir -p $out/{bin,share,lib/clash-verge/resources}
> +
> +    cp -r ${unwrapped}/share/* $out/share
> +    ln -s ${service}/bin/clash-verge-service $out/bin/clash-verge-service
> +    cp -r ${unwrapped}/bin/clash-verge $out/bin/clash-verge
> +    ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo
> +    ln -s ${mihomo}/bin/mihomo $out/bin/verge-mihomo-alpha

@linsui It's hardcode in the source. The only way to remove alpha is patch. No simple way to patch the source because it was locked at Cargo.lock.

Upd: I finally find It was defined in webui. So the alpha was removed in the ui.
