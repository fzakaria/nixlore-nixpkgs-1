From: "MatthieuBarthel" <MatthieuBarthel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postal: init at 3.5.0; nixos/postal: init module
Date: Mon, 17 Mar 2025 14:42:27 +0000
Message-ID: <388939.rc1998905873@nixpkgs.nixlore.dev>
In-Reply-To: <388939.rc1996981442@nixpkgs.nixlore.dev>
References: <388939@nixpkgs.nixlore.dev> <388939.rc1996981442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388939#discussion_r1998905873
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

After consideration I think smtp is the primary service to expose, the other one would be the web UI, which depends on the proxy and is easy to setup aside, I went ahead with this and added a note about the different ports in the `openFirewall` option.
