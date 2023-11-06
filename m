From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Mon, 06 Nov 2023 18:19:33 +0000
Message-ID: <265783.rc1383773403@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1383765677@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1383765677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1383773403
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,339 @@
> [...]
> +
> +        serviceConfig = {
> +          Type = "oneshot";
> +          User = "${cfg.user}";
> +          Group = "${cfg.user}";
> +          ExecStartPre = pkgs.writeShellScript "${cfg.user}-config" ''
> +            # create the config file
> +            ${nodejs}/bin/node ${connector}/build-cli/bwdc.js data-file

Did not even realise this existed  
*takes notes*
