From: "Chaostheorie" <Chaostheorie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/checkmk-agent: init module, checkmk-agent: init at 2.5.0
Date: Sat, 03 Jan 2026 12:09:33 +0000
Message-ID: <399463.rc2658890022@nixpkgs.nixlore.dev>
In-Reply-To: <399463.rc2658679799@nixpkgs.nixlore.dev>
References: <399463@nixpkgs.nixlore.dev> <399463.rc2658679799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399463#discussion_r2658890022
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/checkmk-agent/package.nix b/pkgs/by-name/ch/checkmk-agent/package.nix
> @@ -0,0 +1,233 @@
> [...]
> +  varnish,
> +  ntpdSupport ? false,
> +  ntp,
> +}:
> +let
> +  major = "2.4.0p12";
> +  patch = "-1";
> +  version = major + patch;

It seems like your simplification removed the patch version here. 

Patch versions are published and `2.4.0p12 != 2.4.0p12-1`. It shouldn't have an impact on the agent script though in this specific case.
