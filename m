From: "giodamelio" <giodamelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] little_boxes: init at 1.10.0
Date: Tue, 19 Mar 2024 16:34:42 +0000
Message-ID: <296973.rc1530725361@nixpkgs.nixlore.dev>
In-Reply-To: <296973.rc1529076231@nixpkgs.nixlore.dev>
References: <296973@nixpkgs.nixlore.dev> <296973.rc1529076231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296973#discussion_r1530725361
X-GitHub-Login: giodamelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    hash = "sha256-Quh09K5meiA39ih/orJWF2WfkuZdymxub1dZvns/q3E=";
> +  };
> +
> +  cargoVendorDir = "vendor";
> +
> +  # Install manpages/completions
> +  nativeBuildInputs = [ installShellFiles ];
> +  postInstall = ''

I was able to improve this a bit, but it still needs a wildcard for one hash. I tried to inline the hash (we could just update it with the version each time), but it depends not just on the source but also the arch `rustc` is building on.

I think it should be pretty stable though, because the whole `target` directory is created fresh during the build, so there should only ever be one `little_boxes-*` directory for the shell to glob on.

The only other alternative I could find is depending on an [external tool](https://github.com/Techcable/cargo-outdir) that is a bit of a hack and not well maintained. I will be following rust-lang/cargo#7546 for a better official solution eventually. Hopefully it is something that can be added to `rustPlatform.buildRustPackage` so every postInstall just has an environment variable for it.
