From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Mon, 09 Dec 2024 19:26:31 +0000
Message-ID: <356796.rc1876563026@nixpkgs.nixlore.dev>
In-Reply-To: <356796.patch.e87b9b1f3e4c@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev> <356796.patch.e87b9b1f3e4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#discussion_r1876563026
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -90,13 +125,17 @@ in
> [...]
>          # which does not recurse into sub-directories.
> -      }
> -    ) (attrNames cfg.policies);
> +      }) (attrNames cfg.policies)
> +      ++ lib.mapAttrsToList (policyName: policyCfg: {
> +        assertion = lib.xor (policyCfg.path != null) (submoduleOptionIsDefined policyCfg.profile);
> +        message = "`security.apparmor.policies.\"${policyName}\"` must define exactly one of either path or profile.";
> +      }) cfg.policies;

```suggestion
      lib.concatLists (
        lib.mapAttrsToList (policyName: policyCfg: [
          {
            # Because, for instance, aa-remove-unknown uses profiles_names_list() in rc.apparmor.functions
            # which does not recurse into sub-directories.
            assertion = match ".*/.*" policyName == null;
            message = "`security.apparmor.policies.\"${policyName}\"' must not contain a slash.";
          }
          {
            assertion = lib.xor (policyCfg.path != null) (submoduleOptionIsDefined policyCfg.profile);
            message = "`security.apparmor.policies.\"${policyName}\"` must define exactly one of either path or profile.";
          }
        }) cfg.policies
      );
```

Since we're mapping over the same value, it'd be better to define all of the assertions here rather than separately
