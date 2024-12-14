From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 14 Dec 2024 21:53:05 +0000
Message-ID: <365218.rc1885400898@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1885362242@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1885362242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1885400898
X-GitHub-Login: thohlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/archtika.nix b/nixos/modules/services/web-apps/archtika.nix
> @@ -0,0 +1,312 @@
> [...]
> +      description = "User account under which archtika runs.";
> +    };
> +
> +    group = mkOption {
> +      type = types.str;
> +      default = "archtika";
> +      description = "Group under which archtika runs.";
> +    };

archtika needs shared access between several services. For example, I wanted an easy way for the `postgres` and `nginx` users to also have read and write access to the `/var/www/archtika-websites` directory, which is easily done with a static group:

```nix
users.groups.${cfg.group} = {
  members = [
    "nginx"
    "postgres"
  ];
};
```

As for the user, an explicit one could probably be omitted, but I think it does no harm to leave it there. Also, I like the idea that the `/var/www/archtika-websites` directory and all its contents are owned by both the archtika user and the group.
