From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Sat, 08 Mar 2025 06:19:52 +0000
Message-ID: <372170.rc1986001332@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1985149946@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1985149946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1986001332
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
> @@ -0,0 +1,89 @@
> [...]
> +  # First half of the magic: mix systemd logic into the otherwise abstract services
> +  options = {
> +    system.services = mkOption {
> +      description = ''
> +        A collection of NixOS [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured as systemd services.
> +      '';
> +      type = types.attrsOf (
> +        types.submoduleWith {

> This proposal already allows arbitrary instance names, as noted in [#372170 (comment)](https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1982364733). I suspect doing it the way you propose makes composition via `imports` impossible. Unless the instances are of type submodule, but then why not do it as already proposed?

Yes i saw that. My concern was about mixing two different scopes together into one freeform string.
Those concerns beeing:
**service kind** and **instance name**. Currently resulting in something like `ghostunnel-plain-old`, which could be `ghostunnel.instances.plain-old` instead. So we acheive a seperation of those concerns. That could maybe also be acheived in a different way. (If even wanted) I had this idea in mind that a `serviceName` could relate to a `packageName` such as in the `ghostunnel` example. This PR already assumes that it is a 1 to 1 relationship, this would only make it more clear.

Let me know what you think.
