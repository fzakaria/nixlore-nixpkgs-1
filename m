From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 08 Jan 2025 18:30:44 +0000
Message-ID: <372170.rc1907622049@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.1acabeebed48@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.1acabeebed48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1907622049
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
> @@ -0,0 +1,28 @@
> [...]
> +  - `systemServices`: similar to does not allow importing a composition of services into `system`. Not sure if that's a good idea in the first place, but I've kept the possibility open.
> +  - `services.abstract`: used in https://github.com/NixOS/nixpkgs/pull/267111, but too weird. Service modules should fit naturally into the configuration system.
> +    Also "abstract" is wrong, because it has submodules - in other words, evalModules results, concrete services - not abstract at all.
> +  - `services.modular`: only slightly better than `services.abstract`, but still weird
> +
> +- No `daemon.*` options. https://github.com/NixOS/nixpkgs/pull/267111/files#r1723206521
> +
> +- For now, do not add an `enable` option, because it's ambiguous. Does it disable at the Nix level (not generate anything) or at the systemd level (generate a service that is disabled)?

+1 to keep the distinction. I had cases where I wanted one or the other.
