From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: backup all rsa_keys
Date: Sat, 15 Jun 2024 21:48:30 +0000
Message-ID: <318347.rc1641556825@nixpkgs.nixlore.dev>
In-Reply-To: <318347.rc1635765522@nixpkgs.nixlore.dev>
References: <318347@nixpkgs.nixlore.dev> <318347.rc1635765522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318347#discussion_r1641556825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/backup.sh b/nixos/modules/services/security/vaultwarden/backup.sh
> @@ -12,6 +12,10 @@ if [[ ! -f "$DATA_FOLDER"/db.sqlite3 ]]; then
>  fi
>  
>  sqlite3 "$DATA_FOLDER"/db.sqlite3 ".backup '$BACKUP_FOLDER/db.sqlite3'"
> -cp "$DATA_FOLDER"/rsa_key.{der,pem,pub.der} "$BACKUP_FOLDER"
> +cp "$DATA_FOLDER"/rsa_key.* "$BACKUP_FOLDER"
>  cp -r "$DATA_FOLDER"/attachments "$BACKUP_FOLDER"
> +if [[ -e "$DATA_FOLDER"/config.json ]]; then

sure, why not
