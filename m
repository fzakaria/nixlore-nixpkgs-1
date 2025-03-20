From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/code-server: recommend libargon2 over `npx argon2-cli`
Date: Thu, 20 Mar 2025 11:08:27 +0000
Message-ID: <388640.rc2005356472@nixpkgs.nixlore.dev>
In-Reply-To: <388640.rc1986901277@nixpkgs.nixlore.dev>
References: <388640@nixpkgs.nixlore.dev> <388640.rc1986901277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388640#discussion_r2005356472
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/code-server.nix b/nixos/modules/services/web-apps/code-server.nix
> @@ -86,7 +86,7 @@ in
>        hashedPassword = lib.mkOption {
>          default = "";
>          description = ''
> -          Create the password with: `echo -n 'thisismypassword' | npx argon2-cli -e`.
> +          Create the password with: {command}`echo -n 'thisismypassword' | nix run nixpkgs#libargon2 -- "$(pwgen 20 -n1)" -e`

How about this?
fish doesn't seem to support $RANDOM
```suggestion
          Create the password with: {command}`echo -n 'thisismypassword' | nix run nixpkgs#libargon2 -- "$(head -c 20 /dev/random | base64)" -e`
```
