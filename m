From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Thu, 25 Sep 2025 10:56:16 +0000
Message-ID: <388939.rc2378666721@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373138309@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373138309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2378666721
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.md b/nixos/modules/services/mail/postal.md
> @@ -0,0 +1,112 @@
> [...]
> +    enable = true;
> +    recommendedProxySettings = true;
> +    virtualHosts.${config.services.postal.domain} = {
> +      enableACME = true;
> +      forceSSL = true;
> +      locations."/".proxyPass = "http://localhost:${toString config.services.postal.settings.web_server.default_port}";
> +    };
> +  };

I added two module options, `enableACME` and `nginx`: https://github.com/NixOS/nixpkgs/pull/388939/commits/29ff31fde8f30c3d56e0638f0e0d7d4997c58d4d

Don't hesitate if you see any improvement that could be done
