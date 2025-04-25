From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: init, 2.2.0 -> 2.2.1
Date: Fri, 25 Apr 2025 14:43:32 +0000
Message-ID: <394995.rc2060381610@nixpkgs.nixlore.dev>
In-Reply-To: <394995.rc2060164831@nixpkgs.nixlore.dev>
References: <394995@nixpkgs.nixlore.dev> <394995.rc2060164831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394995#discussion_r2060381610
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/openbao.nix b/nixos/modules/services/security/openbao.nix
> @@ -0,0 +1,163 @@
> [...]
> +            ui = true;
> +
> +            listener.default = {
> +              type = "tcp";
> +              tls_acme_email = config.security.acme.defaults.email;
> +              tls_acme_domains = [ "example.com" ];
> +              tls_acme_disable_http_challenge = true;
> +            };

No and I don't think our acme module is too nice for this. We don't have systemd creds reload, there's quite a lot you need to set to get it to work, you need to create another group. I think the built-in one is better for now.
