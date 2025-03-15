From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Sat, 15 Mar 2025 18:52:58 +0000
Message-ID: <388939.rc1997221865@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc1996981442@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc1996981442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r1997221865
X-GitHub-Login: MatthieuBarthel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postal.md b/nixos/modules/services/mail/postal.md
> @@ -0,0 +1,108 @@
> [...]
> +    aQIhALHQuRQc52ecljm/wbFJ7HNvsM3mFYl5xrzfxMLPyZVBAiBLaPHzo36GNv7K
> +    m7Exco997mq9jJrfn3VhFtwbJmRE0QIhAM7fzud2xue48DlTvvD7TsrjyGGw+Tha
> +    Vn45rvYNYAyq
> +    -----END PRIVATE KEY-----
> +  '';
> +
> +in {
> +  networking.firewall.allowedTCPPorts = [ 443 465 ];

Should it only open the SMTP (`smtp_server.default_port`) port? For the HTTP port (`web_server.default_port`) I would not open it because the service should be behind a proxy, maybe I can add an option to configure a nginx vhost but I'm not sure if it's a good practice. Also there is healthchecks ports (for the smtp server and each worker), it could be a separate option but not sure either for them :)
