From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Sun, 23 Mar 2025 16:59:39 +0000
Message-ID: <387625.rc2009166503@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r2009166503
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,923 @@
> [...]
> +            RestrictNamespaces = true;
> +            RestrictRealtime = true;
> +            RestrictSUIDSGID = true;
> +            ExecReload = [
> +              " " # This is needed to clear the ExecReload definitions from upstream
> +            ];
> +            ExecStart = [
> +              " " # This is needed to clear the ExecStart definitions from upstream

Do we need to? We could install the configuration into `/etc`, at which point their definitions work just fine.

Notably, they do some fancy things to permit `ExecReload`, which is important since the upstream manual instructs you to use `systemctl reload` to refresh config. Their service makes extensive use of that SIGHUP to prevent having to take the service down, we should properly support this - the current config results in some unnecessary downtime.
