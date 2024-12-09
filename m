From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 06:53:12 +0000
Message-ID: <347797.rc1875450660@nixpkgs.nixlore.dev>
In-Reply-To: <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.patch.5fdf5733b01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1875450660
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

I wouldn't consider myself an authoritative source, but in general RFC 42 implementations tend to leave `extraConfig` as it's own option next to `settings`, i.e:
```nix
foo = {
  settings = {...};
  extraConfig = ''
    some-text
  ''; 
}
```

That should be simpler than filtering the attributes to ensure ordering, since you can "hard code" the ordering instead by concatenating the regular config and the extraConfig
