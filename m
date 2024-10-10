From: "toast003" <toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] handheld-daemon-ui: init at 3.2.3
Date: Thu, 10 Oct 2024 07:07:19 +0000
Message-ID: <305027.rc1794809698@nixpkgs.nixlore.dev>
In-Reply-To: <305027.rc1792011992@nixpkgs.nixlore.dev>
References: <305027@nixpkgs.nixlore.dev> <305027.rc1792011992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305027#discussion_r1794809698
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/handheld-daemon.nix b/nixos/modules/services/hardware/handheld-daemon.nix
> @@ -31,6 +40,11 @@ in
>  
>        restartIfChanged = true;
>  
> +      path = mkIf cfg.ui.enable [
> +        pkgs.handheld-daemon-ui

Accidentally started a review instead of commenting so I'll post my comment again:

I'm not sure what you mean?

Handheld-daemon needs the ui to be in it's PATH, so I would need to wrap handheld-daemon, not the ui
