From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 14:09:59 +0000
Message-ID: <265783.rc1398408094@nixpkgs.nixlore.dev>
In-Reply-To: <265783.rc1398326283@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.rc1398326283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398408094
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,304 @@
> [...]
> +      description = lib.mdDoc "User to run the program.";
> +      default = "bwdc";
> +    };
> +
> +    directory = mkOption {
> +      type = types.path;
> +      description = lib.mdDoc "Folder to store the config file.";
> +      default = "/etc/bitwarden/bwdc";

It used to be a better default as the data.json stuck around, now its a lot more ephemeral.  
Might even be able to remove this option
