From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agnos: init at 0.1.0, nixos/agnos: init
Date: Sun, 06 Apr 2025 12:46:27 +0000
Message-ID: <351678.rc2030142472@nixpkgs.nixlore.dev>
In-Reply-To: <351678.patch.7757648f8243@nixpkgs.nixlore.dev>
References: <351678@nixpkgs.nixlore.dev> <351678.patch.7757648f8243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351678#discussion_r2030142472
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/agnos.nix b/nixos/modules/security/agnos.nix
> @@ -0,0 +1,306 @@
> [...]
> +            If a relative path is specified, the file will be created in `${stateDir}`.
> +          '';
> +        };
> +      };
> +    };
> +in
> +{
> +  options.security.agnos = with lib; {

```suggestion
  options.security.agnos = {
```
`with lib;` is discouraged in new code. Either use a more specific inherit expression or add `lib.`
