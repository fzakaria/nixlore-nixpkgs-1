From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumiPackages: move implementation to pkgs/by-name
Date: Tue, 25 Mar 2025 15:54:04 +0000
Message-ID: <386789.rc2012424978@nixpkgs.nixlore.dev>
In-Reply-To: <386789.patch.55e531a5e579@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev> <386789.patch.55e531a5e579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789#discussion_r2012424978
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulumi/with-packages.nix b/pkgs/by-name/pu/pulumi/with-packages.nix
> @@ -0,0 +1,35 @@
> [...]
> +#   warning: using pulumi-resource-* from $PATH at /nix/store/*
> +# See also https://github.com/pulumi/pulumi/issues/14525
> +#
> +# We can install packages alongside pulumi executable, but that would only
> +# suppress the warning for packages that are bundled with the official
> +# distribution. Refer to the implementation of workspace.IsPluginBundled:
> +# https://pkg.go.dev/github.com/pulumi/pulumi/sdk/v3@v3.150.0/go/common/workspace#IsPluginBundled
> +# https://github.com/pulumi/pulumi/blob/v3.150.0/sdk/go/common/workspace/plugins.go#L2202-L2210

It's unclear to me what you are trying to say: so we still get the warning.
instead of symlinking we could copy the executable.
It would be neat to have this in a small `doc/languages-frameworks/pulumi.section.md`, it could start with just 3 lines showing an example of `pulumi.withPackages`.
This can be done later by whoever. Just that you look motivated :)
