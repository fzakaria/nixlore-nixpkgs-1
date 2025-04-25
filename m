From: "cipherboy" <cipherboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openbao: init, 2.2.0 -> 2.2.1
Date: Fri, 25 Apr 2025 15:02:24 +0000
Message-ID: <394995.rc2060415119@nixpkgs.nixlore.dev>
In-Reply-To: <394995.rc2060164831@nixpkgs.nixlore.dev>
References: <394995@nixpkgs.nixlore.dev> <394995.rc2060164831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394995#discussion_r2060415119
X-GitHub-Login: cipherboy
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

We do have one bug here: https://github.com/openbao/openbao/issues/1232 -- not sure if this is a certmagic documentation issue I misunderstood, but I think it only manifests in read-only default paths.
