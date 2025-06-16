From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlsrpt-reporter: init at 0.5.0
Date: Mon, 16 Jun 2025 16:17:30 +0000
Message-ID: <415483.rc2150390676@nixpkgs.nixlore.dev>
In-Reply-To: <415483.patch.863d3a151d9e@nixpkgs.nixlore.dev>
References: <415483@nixpkgs.nixlore.dev> <415483.patch.863d3a151d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415483#discussion_r2150390676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/tlsrpt.nix b/nixos/modules/services/mail/tlsrpt.nix
> @@ -0,0 +1,324 @@
> [...]
> +
> +    systemd.services.tlsrpt-reportd = {
> +      description = "TLSRPT report generator";
> +      documentation = [ "man:tlsrpt-reportd(1)" ];
> +
> +      wantedBy = [ "multi-user.target" ];
> +
> +      restartTriggers = [ "/etc/tlsrpt/reportd.cfg" ];

```suggestion
      restartTriggers = [ config.environment.etc."tlsrpt/reportd.cfg".source ];
```
I couldn't find any evidence that this would be working. We basically write the contents of this option to a file (https://github.com/NixOS/nixpkgs/blob/7f06b11f32b2c5574c86fc7ed00b97401179965f/nixos/lib/systemd-lib.nix#L586-L592) and trigger a restart when that changes. Supplying a constant path to a file seems not to be handled, hence we would never trigger a restart here. Not sure if the other files should be included as well, didn't look anything up in the upstreams doc/code/etc.
