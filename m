From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/code-server: recommend libargon2 over `npx argon2-cli`
Date: Mon, 10 Mar 2025 09:22:18 +0000
Message-ID: <388640.rc1986901277@nixpkgs.nixlore.dev>
In-Reply-To: <388640.patch.facba1f63ada@nixpkgs.nixlore.dev>
References: <388640@nixpkgs.nixlore.dev> <388640.patch.facba1f63ada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388640#discussion_r1986901277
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

```suggestion
          Create the password with: {command}`echo -n 'thisismypassword' | nix run nixpkgs#libargon2 -- '$(pwgen 20 -n1)' -e`
```
These should be single quotes, otherwise the package must be in PATH already.
