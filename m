From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Thu, 30 Jan 2025 00:03:08 +0000
Message-ID: <365218.rc1934827709@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1934326500@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1934326500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1934827709
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,317 @@
> [...]
> +        isSystemUser = true;
> +        group = cfg.group;
> +      };
> +
> +      users.groups.${cfg.group} = {
> +        members = [
> +          "nginx"
> +          "postgres"

The PostgreSQL user needs access to delete files in the `/var/www/archtika-websites` directory, and since this directory and the files in it are owned by the `archtika` user and group, it is easiest to grant this permission by assigning it to the group. So that is all it does, grant permissions to this specific directory, as I rely heavily on PostgreSQL and PostgREST for this application for simplicity.
