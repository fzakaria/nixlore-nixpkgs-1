From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 09 Dec 2024 20:16:08 +0000
Message-ID: <347797.rc1876699713@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc1875450660@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc1875450660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r1876699713
X-GitHub-Login: maevii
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

The parser was mostly copied from [znc](https://github.com/NixOS/nixpkgs/blob/c636130b369ff944bb1c3560c8bb9377e6082975/nixos/modules/services/networking/znc/default.nix)'s module along with its `extraConfig` impl, and I think now that it's there there's no point in going back to a classical implementation. IMO being able to insert text into otherwise nix-expressed sections is pretty nice, especially since the parser makes it possible to express `extraConfig` as a list of strings instead of one big multiline string.
