From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 18 Sep 2024 19:59:12 +0000
Message-ID: <324911.rc1765641826@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1765626303@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1765626303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1765641826
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -157,354 +285,594 @@ in
> [...]
> +        message = "Xen's debugging features are enabled, but logging is disabled. This is most likely not what you want.";
> +      }
> +      {
> +        assertion = cfg.store.settings.quota.maxWatchEvents >= cfg.store.settings.quota.maxOutstanding;
> +        message = ''
> +          Upstream Xen recommends that maxWatchEvents be equal to or greater than maxOutstanding,
> +          in order to mitigate denial of service attacks from malicious frontends.
> +        '';

The quota stuff should certainly be kept, otherwise users might unknowingly open themselves to a known security vulnerability. The tracing stuff is more of a footgun, but could be replaced with a `lib.warn` with no issues. I don't see why someone would want to debug Xen without logs though.
