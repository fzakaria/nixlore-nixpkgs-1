From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Thu, 14 Dec 2023 14:18:12 +0000
Message-ID: <274220.rc1426779619@nixpkgs.nixlore.dev>
In-Reply-To: <274220.rc1426762088@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev> <274220.rc1426762088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#discussion_r1426779619
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/waagent/default.nix b/pkgs/applications/networking/cluster/waagent/default.nix
> @@ -1,25 +1,18 @@
> [...]
> +  # the latest python version that waagent test against according to https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/.github/workflows/ci_pr.yml#L75
> +, python39
> +, substituteAll
>  }:
>  
>  let
>    inherit (lib) makeBinPath;
> +  python = python39;

Ugh, I wanted to replace all occurences with `python`, and leave the detail it's 3.9 to that let binding - and forgot to update the references. PTAL.
