From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Thu, 25 Sep 2025 10:57:11 +0000
Message-ID: <388939.rc2378669000@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc2373139962@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc2373139962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r2378669000
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.md b/nixos/modules/services/mail/postal.md
> @@ -0,0 +1,112 @@
> [...]
> +      enableACME = true;
> +      forceSSL = true;
> +      locations."/".proxyPass = "http://localhost:${toString config.services.postal.settings.web_server.default_port}";
> +    };
> +  };
> +
> +  # needed because we changed the certificate group owner
> +  users.users.nginx.extraGroups = [ "postal" ];

This is now done via the new modules options, I will rework the doc and remove this
