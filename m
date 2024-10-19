From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swapspace: init module
Date: Sat, 19 Oct 2024 15:17:49 +0000
Message-ID: <348588.rc1807383181@nixpkgs.nixlore.dev>
In-Reply-To: <348588.rc1800377347@nixpkgs.nixlore.dev>
References: <348588@nixpkgs.nixlore.dev> <348588.rc1800377347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348588#discussion_r1807383181
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/swapspace.nix b/nixos/modules/services/system/swapspace.nix
> @@ -0,0 +1,103 @@
> [...]
> +        "swap.target"
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +      documentation = [ "man:swapspace(8)" ];
> +      description = "Swapspace, a dynamic swap space manager";
> +      serviceConfig = {
> +        ExecStart = "${lib.getExe cfg.package} -c ${configFile}";
> +        StateDirectory = lib.mkIf (cfg.settings.swappath == "/var/lib/swapspace") "swapspace";

I'm usually against spending any effort to allow any directory outside of `/var/lib/`, since systemd really really wants this and I don't see much benefit in allowing other locations. But since you seem to have already implemented this, we can just leave it.

Can you please double-check that the permissions are correct, i.e. that a normal user can't read the swap files (`ls -l /var/lib/swapspace`)?
