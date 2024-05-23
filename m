From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Thu, 23 May 2024 03:50:46 +0000
Message-ID: <310474.rc1610928802@nixpkgs.nixlore.dev>
In-Reply-To: <310474.rc1609726492@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.rc1609726492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1610928802
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/todesk.nix b/nixos/modules/services/monitoring/todesk.nix
> @@ -0,0 +1,47 @@
> [...]
> +      description = "ToDesk Daemon Service";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" "nss-lookup.target" ];
> +      after = [ "network-online.target" ];
> +      before = [ "nss-lookup.target" ];
> +      requires = [ "dbus.service" ];
> +      preStart = "install ${pkgs.todesk}/opt/todesk/start.sh /opt/todesk/bin/start.sh&&cp -rf ${pkgs.todesk}/opt/todesk/* /opt/todesk&&chown ${cfg.user} /opt/todesk &&chmod +x /opt/todesk/start.sh&&sed -i 's#sudo#${pkgs.sudo}/bin/sudo#g' /opt/todesk/start.sh";

> 真的完全没必要搞得这么复杂…… 而且/opt一般来讲不存在，不是很懂这段是在做什么
> 
> ```nix
>       preStart = ''
>       	install ${pkgs.todesk}/opt/todesk/start.sh /opt/todesk/bin/start.sh && \
>       	cp -rf ${pkgs.todesk}/opt/todesk/* /opt/todesk && \
>       	chown ${cfg.user} /opt/todesk && \
>       	chmod +x /opt/todesk/start.sh && \
>       	sed -i 's#sudo#${pkgs.sudo}/bin/sudo#g' /opt/todesk/start.sh
>      ‘’;
> ```

ToDesk_Service并不能在root下正常执行，可能需要指定一个用户完成。
