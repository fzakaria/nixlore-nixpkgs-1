From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amule: fix and improve
Date: Sun, 14 Dec 2025 05:46:46 +0000
Message-ID: <403310.rc2616747565@nixpkgs.nixlore.dev>
In-Reply-To: <403310.rc2274898866@nixpkgs.nixlore.dev>
References: <403310@nixpkgs.nixlore.dev> <403310.rc2274898866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403310#discussion_r2616747565
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
> @@ -1,89 +1,506 @@
> [...]
> +      CoreCommand = "";
> +      GUIEnabled = 0;
> +      GUICommand = "";
> +    };
> +    HTTPDownload = {
> +      URL_1 = "";
> +    };
> +  };

If it autogenerates all of that, we don't need to include it in the module. We might just be able to generate a blank settings file by default (or one just including the few settings the user added), and Amule will overwrite it with the missing defaults when it runs, while keeping the configured settings as they are.
