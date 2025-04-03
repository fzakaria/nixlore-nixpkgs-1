From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/config/sysctl: set options from nested set, as they become available
Date: Thu, 03 Apr 2025 19:44:06 +0000
Message-ID: <392127.rc2027633699@nixpkgs.nixlore.dev>
In-Reply-To: <392127.rc2027520405@nixpkgs.nixlore.dev>
References: <392127@nixpkgs.nixlore.dev> <392127.rc2027520405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392127#discussion_r2027633699
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -1,85 +1,634 @@
> [...]
> +    };
>    };
> 
>    config = {
> +    systemd = {
> +      paths =
> +        {
> +          "nixos-sysctl@" = {

> I'm not a fan of rolling our own solution here. `sysctl.d` already [documents](https://www.freedesktop.org/software/systemd/man/latest/sysctl.d.html#id-1.8.3) on how to use a combination of udev rules to re-invoke `systemd-sysctl` with a (prefix-based) subset of sysctl keys. Deviating even further from the upstream recommended way of doing this isn't something I'm feeling comfortable about.
> 
> What about we switch the approach to use systemd-sysctl, and re-invoke it whenever our sysctl config changes? I assume us not doing this yet was the reason for using tmpfiles in first place.

This is what we are already doing. If the configuration changes, systemd-sysctl will be reloaded:

```nix
    systemd.services.systemd-sysctl = {
      wantedBy = [ "multi-user.target" ];
      restartTriggers = [ config.environment.etc."sysctl.d/60-nixos.conf".source ];
    };
```

> For the few cases where (for example) network interfaces appearing late is an issue, we can refer to the systemd udev example, and users manually adding it.

When I proposed #391329 for dealing with sysfs, I initially used a unified configuration to be applied once with `systemd-tmpfiles` during system startup (or after configuration change), but people specifically complained about the inability of that approach to apply values for options not available immediately, noting that `boot.kernel.sysctl` has the same problem.

Using udev rules allows for great flexibility, but udev rules are difficult to describe declaratively. Relying on path units allows us to just set the configured value when the path becomes available, without needing to reason about module or device node availability.

I could split up or rather reduce this PR to allow configuration nested attribute sets, but still rely `systemd-sysctl` (called once with a unified configuration on system startup and re‐configuration).

It might also be an option to use path units, but set the individual sysctls with `systemd-sysctl` instead of `systemd-tmpfiles`, although I suspect that it might be an unacceptably large deviation from the canonical way of setting sysctls in your opinion.

A third alternative could be to try to model common use cases (e.g. availability of a module or device node) and introduce another set of configuration options that allows to declaratively describe sysctls to be set in reaction to certain events using udev rules.
