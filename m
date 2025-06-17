From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Tue, 17 Jun 2025 09:56:16 +0000
Message-ID: <388463.rc2151851853@nixpkgs.nixlore.dev>
In-Reply-To: <388463.patch.cdfecf59dfd6@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev> <388463.patch.cdfecf59dfd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#discussion_r2151851853
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot/2_3.nix b/pkgs/by-name/do/dovecot/2_3.nix
> @@ -0,0 +1,24 @@
> +{
> +  callPackage,
> +  fetchpatch,
> +  dovecot_pigeonhole_2_3,
> +  dovecot_exporter_2_3,
> +  dovecot_fts_xapian_2_3,
> +}@args:
> +callPackage ./generic.nix args {

Why do we need to pass args in? Here, `args` came from `callPackage`, so there should be no reason to re-apply them when using `callPackage` to import generic.nix, unless it is a _different_ `callPackage` with a different set of `autoArgs`.

```suggestion
callPackage ./generic.nix { } {
```

Are you doing this so that `.override` works in a particular way? If so maybe that should get a comment.
