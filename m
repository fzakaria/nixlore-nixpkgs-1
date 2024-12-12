From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Thu, 12 Dec 2024 21:23:25 +0000
Message-ID: <347797.rc1882904305@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc1875450660@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc1875450660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1882904305
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,543 @@
> [...]
> +        };
> +
> +        settings = mkOption {
> +          description = ''
> +            Configuration for VPP, see <https://fd.io/docs/vpp/master/configuration/reference.html> for details.
> +
> +            Nix value declared here will be translated directly to the config format VPP uses. Attributes
> +            called `extraConfig` will be inserted verbatim into the resulting config file.

If it's necessary for certain configs to be possible (i.e specifying an attribute twice may override one of the definitions) due to the way `vpp` configuration syntax is I might think differently, but I'm inclined to think that `znc` is the outlier here - the code in question hasn't changed in six years, and it still uses the now discouraged `with lib;`. Again, I'm not an authoritative source, but I'm not sure that I see the benefit here.
