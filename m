From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ooklaserver: init module
Date: Wed, 02 Oct 2024 20:24:53 +0000
Message-ID: <345917.rc1785209052@nixpkgs.nixlore.dev>
In-Reply-To: <345917.patch.91ff788809f2@nixpkgs.nixlore.dev>
References: <345917@nixpkgs.nixlore.dev> <345917.patch.91ff788809f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345917#discussion_r1785209052
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ooklaserver.nix b/nixos/modules/services/misc/ooklaserver.nix
> @@ -0,0 +1,201 @@
> [...]
> +          Type = "simple";
> +          Restart = "always";
> +
> +          DynamicUser = true;
> +
> +          LoadCredential = [
> +            "cert.pem:${config.security.acme.certs.${cfg.domain}.directory}/cert.pem"
> +            "key.pem:${config.security.acme.certs.${cfg.domain}.directory}/key.pem"

```suggestion
            "cert.pem:${cfg.tlsCertificate}"
            "key.pem:${cfg.tlsKey}"
```
