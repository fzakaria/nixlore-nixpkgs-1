From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postsrsd: 1.12 -> 2.0.10 + corresponding service changes
Date: Tue, 03 Jun 2025 07:53:06 +0000
Message-ID: <397316.rc2123030766@nixpkgs.nixlore.dev>
In-Reply-To: <397316.rc2121116663@nixpkgs.nixlore.dev>
References: <397316@nixpkgs.nixlore.dev> <397316.rc2121116663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397316#discussion_r2123030766
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postsrsd.nix b/nixos/modules/services/mail/postsrsd.nix
> @@ -7,16 +7,52 @@
> [...]
> +    domains = ${libconfuseDomains}
> +    separator = "${cfg.separator}"
> +    socketmap = "unix:${runtimeDirectory}/socket"
> +
> +    # Disable postsrsd's jailing in favor of confinement with systemd.
> +    unprivileged-user = ""
> +    chroot-dir = ""
> +  '';

Urg, sorry @bennofs, this was more confusing than I realized.

You can just set the new `domains` option to whatever you were setting `domain` to before. You don't have to set `srs-domain` explicitly, see https://github.com/roehling/postsrsd/blob/2.0.10/doc/postsrsd.conf#L32C19-L32C71:

> If unset, the first configured local domain is used.

> @jfly is it therefore possible for us to replace the excludeDomains removal module with a rename module?

Yes, that would be correct. I intentionally didn't do this because I wanted to draw people's attention to the v2 release notes. Probably not the right way to do this.
