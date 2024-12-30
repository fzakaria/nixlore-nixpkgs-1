From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: update a few defaults
Date: Mon, 30 Dec 2024 18:18:05 +0000
Message-ID: <369242.rc1899717155@nixpkgs.nixlore.dev>
In-Reply-To: <369242.rc1899706512@nixpkgs.nixlore.dev>
References: <369242@nixpkgs.nixlore.dev> <369242.rc1899706512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369242#discussion_r1899717155
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -416,7 +420,8 @@ in {
>      config = {
>        dbtype = mkOption {
>          type = types.enum [ "sqlite" "pgsql" "mysql" ];
> -        default = "sqlite";
> +        default = if versionAtLeast "25.05" config.system.stateVersion then "pgsql" else "sqlite";

> Perhaps we should also put out an eval warning that sqlite is being used despite being unfit for production.

Non-actioanble eval warnings are something I'd like to avoid, that only results in people ignoring warnings. There's this problem-infrastructure that we can probably use (I don't know if it's nixpkgs-only or also useful for nixos) if it gets merged at some point.

> The intention would be to prevent users like me who have an old stateVersion on their existing machine from unknowingly using sqlite when that's something you really don't want with (currently) not even a way out.

The release notes explicitly mention this. So I'd argue the next time people read these release-notes, they'll be aware (this is of course based on my _expectation_ that people read release-notes).

> Existing users too would need to explicitly choose their current database which would theoretically be a "breaking" change but hardly a bad

I mean that would only break people who haven't set their dbtype already, i.e. sqlite users only though. So perhaps that's the way to go.
