From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sonarr: add settings option
Date: Mon, 03 Feb 2025 22:23:40 +0000
Message-ID: <373576.rc1940176370@nixpkgs.nixlore.dev>
In-Reply-To: <373576.rc1917422114@nixpkgs.nixlore.dev>
References: <373576@nixpkgs.nixlore.dev> <373576.rc1917422114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373576#discussion_r1940176370
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sonarr.nix b/nixos/modules/services/misc/sonarr.nix
> @@ -27,6 +41,31 @@ in
>          '';
>        };
>  
> +      settings = lib.mkOption {
> +        inherit (settingsFormat) type;
> +        description = "An attribute set containing Sonarr configuration settings.";

hmm. I agree here, that having backwards-compatible is a good goal. But something like `UpdateMechanism` is something everybody would want. You can not update it from within the application.

But apart from that: i just discovered, that using env-vars is now possible: https://github.com/Sonarr/Sonarr/pull/6746

So i guess i have to rework this. specially for the API-KEY, ...

PS: sorry for the delayed response.
