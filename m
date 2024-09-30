From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Mon, 30 Sep 2024 16:31:48 +0000
Message-ID: <278704.rc1781436639@nixpkgs.nixlore.dev>
In-Reply-To: <278704.r2338041959@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.r2338041959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1781436639
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix b/nixos/tests/nextcloud/with-declarative-redis-and-secrets.nix
> @@ -122,5 +122,19 @@ in {
>  
>      # redis cache should not be empty
>      nextcloud.fail('test "[]" = "$(redis-cli --json KEYS "*")"')
> +
> +    # Create a backup, nuke the instance, restore the backup & check that everything works
> +    nextcloud.systemctl("start --wait nextcloud-update-db.service")

Hmm I don't know why this isn't merged with the other tests :thinking: 

Gonna check later, but nothing we should do in this PR.
