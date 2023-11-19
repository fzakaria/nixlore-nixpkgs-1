From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 05:29:21 +0000
Message-ID: <265783.rc1398326483@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1738544963@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1738544963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398326483
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,304 @@
> [...]
> +    interval = mkOption {
> +      type = types.str;
> +      default = "*:0,15,30,45";
> +      description = lib.mdDoc "The interval when to run the connector. This uses systemd's OnCalendar syntax.";
> +    };
> +
> +    ldap = mkOption {
> +      description = lib.mdDoc "Options to configurate LDAP.";

```suggestion
      description = lib.mdDoc "Options to configure the LDAP connection.";
```
I'm not sure if `configurate` is technically a word, but it's certainly an uncommon one in comparison to `configure` :-)

Also, be a little more clear about what the options pertain to.
