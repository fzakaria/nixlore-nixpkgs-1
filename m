From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sun, 19 Nov 2023 06:43:49 +0000
Message-ID: <265783.rc1398333632@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1738544963@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1738544963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398333632
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,304 @@
> [...]
> +        description = "Path to file that contains LDAP password for user in {option}`ldap.username";
> +      };
> +      bitwarden = {
> +        client_path_id = mkOption rec {
> +          type = types.str;
> +          description = "Path to file that contains Client ID.";
> +        };
> +        client_path_secret = mkOption rec {

```suggestion
      ldap = mkOption {
        type = types.str;
        description = "Path to file that contains LDAP password for user in {option}`ldap.username";
      };
      bitwarden = {
        client_path_id = mkOption {
          type = types.str;
          description = "Path to file that contains Client ID.";
        };
        client_path_secret = mkOption {
```
Putting `rec` everywhere is a bad habit. Only use it when you really need it.
