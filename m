From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sat, 20 Sep 2025 19:46:39 +0000
Message-ID: <398587.rc2365780685@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2347397006@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2347397006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2365780685
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-firewalld.nix b/nixos/modules/services/networking/firewall-firewalld.nix
> @@ -0,0 +1,61 @@
> [...]
> +{
> +  config = lib.mkIf (cfg.enable && cfg.backend == "firewalld") {
> +    assertions = [
> +      {
> +        assertion = cfg.interfaces == { };
> +        message = ''
> +          Per interface configurations is not supported with the firewalld
> +          based firewall. Create zones with `services.firewalld.zones` instead.

> I'll just patch these two modules instead.

That's great, and counts as above and beyond in my book. Thanks!

But I still feel like this assertion would greatly benefit from a `showDefs` or a list of definition `files`. Errors that tell users _where_ to look are much more helpful.
