From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/acme: improve scalability - reduce superfluous unit activations
Date: Fri, 08 Aug 2025 11:44:29 +0000
Message-ID: <422076.rc2262722426@nixpkgs.nixlore.dev>
In-Reply-To: <422076.rc2251250125@nixpkgs.nixlore.dev>
References: <422076@nixpkgs.nixlore.dev> <422076.rc2251250125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422076#discussion_r2262722426
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -411,11 +409,8 @@ in
> [...]
>      systemd.services.caddy = {
> -      wants = map (certName: "acme-finished-${certName}.target") vhostCertNames;
> -      after =
> -        map (certName: "acme-selfsigned-${certName}.service") vhostCertNames
> -        ++ map (certName: "acme-${certName}.service") independentCertNames; # avoid loading self-signed key w/ real cert, or vice-versa
> -      before = map (certName: "acme-${certName}.service") dependentCertNames;
> +      wants = map (certName: "acme-${certName}.service") vhostCertNames;
> +      after = map (certName: "acme-${certName}.service") vhostCertNames;

I've kept httpd and nginx's config in sync, but caddy was structured in a completely different fashion. As the tests pass I think it's in a status-quo state comparable as to how it was before - and looking at the tests like this:

```
# FIXME reloading caddy is not sufficient to load new certs.
# Restart it manually until this is fixed.
```

it appears that the whole reload story with caddy wasn't actually properly done so far. Not sure whether this should be extended within this PR as it's already quite big. I think I haven't made it worse from before, though ...
