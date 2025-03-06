From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/crowdsec: init
Date: Thu, 06 Mar 2025 20:32:13 +0000
Message-ID: <387625.rc1984011855@nixpkgs.nixlore.dev>
In-Reply-To: <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
References: <387625@nixpkgs.nixlore.dev> <387625.patch.f3e14e4cc453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387625#discussion_r1984011855
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,841 @@
> [...]
> +                  example = [
> +                    {
> +                      name = "postoverflows/whitelist_my_dns_domain";
> +                      description = "Whitelist my reverse DNS";
> +                      whitelist = {
> +                        reason = "Don't ban me";
> +                        expression = [
> +                          "evt.Enriched.reverse_dns endsWith '.asnieres.rev.numericable.fr.'"

I understand this is from the crowdsec docs but I feel like we should use a domain we control, a made up .local domain, or the crowdsec domain
