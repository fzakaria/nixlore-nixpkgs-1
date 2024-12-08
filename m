From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/apparmor: policy activation tristate and policy path support
Date: Sun, 08 Dec 2024 01:30:23 +0000
Message-ID: <356796.rc1874591042@nixpkgs.nixlore.dev>
In-Reply-To: <356796.rc1866593061@nixpkgs.nixlore.dev>
References: <356796@nixpkgs.nixlore.dev> <356796.rc1866593061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356796#discussion_r1874591042
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -42,22 +51,55 @@ in
> [...]
> +                  default = null;
> +                  description = "A path of a profile to include. Incompatible with profile.";
> +                  apply =
> +                    p:
> +                    assert (
> +                      lib.assertMsg (
> +                        (p != null && !options.profile.isDefined) || (p == null && options.profile.isDefined)
> +                      ) "`security.apparmor.policies.\"${name}\"` must define exactly one of either path or profile."

> Am i mistaken here?

This is correct, but I think there is a better solution here

Since assertions don't really exist in submodules, we can instead create these assertions from the top-level context by mapping over each policy (we can also simplify this assertion with an XOR operator)

```nix
{
  config = {
    assertions = lib.mapAttrsToList (policyName: policyCfg: {
      assertion = lib.xor policyCfg.profile.isDefined (policyCfg.path != null);
      message = "`security.apparmor.policies.\"${policyName}\"` must define exactly one of either path or profile.";
    }) cfg.policies;
  };
}
```
