From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/h2o: ACME support + fixups; h2o: add passthru.tests
Date: Sat, 22 Feb 2025 03:24:40 +0000
Message-ID: <383282.rc1966413817@nixpkgs.nixlore.dev>
In-Reply-To: <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
References: <383282@nixpkgs.nixlore.dev> <383282.patch.093d5cfaea4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383282#discussion_r1966413817
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/h2o/default.nix b/nixos/modules/services/web-servers/h2o/default.nix
> @@ -258,6 +384,67 @@ in
> [...]
> +          # FIXME: like NGINX’s FIXME, there’s probably a better way to do
> +          # this.
> +          StartLimitIntervalSec = 0;
> +        };
> +        serviceConfig = {
> +          Type = "oneshot";
> +          TimeoutSec = 60;
> +          ExecCondition = "/run/current-system/systemd/bin/systemctl -q is-active h2o.service";

I don't think I've ever seen a path like this written out in a nixos module. I don't see a problem with it, I just couldn't help but comment.
