From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dnsproxy: support systemd credentials in flags
Date: Sun, 04 Aug 2024 15:34:36 +0000
Message-ID: <332268.rc1703263093@nixpkgs.nixlore.dev>
In-Reply-To: <332268.patch.70b8435abac9@nixpkgs.nixlore.dev>
References: <332268@nixpkgs.nixlore.dev> <332268.patch.70b8435abac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332268#discussion_r1703263093
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsproxy.nix b/nixos/modules/services/networking/dnsproxy.nix
> @@ -67,19 +79,42 @@ in
>        '';
>      };
>  
> +    # Allows files to be securely passed in command-line flags through systemd credentials
> +    secretFlags = mkOption {

I don't love the name of this option, but can't think of anything better. Suggestions are welcome
