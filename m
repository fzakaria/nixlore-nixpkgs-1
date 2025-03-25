From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pulumiPackages: move implementation to pkgs/by-name
Date: Tue, 25 Mar 2025 17:29:21 +0000
Message-ID: <386789.rc2012594819@nixpkgs.nixlore.dev>
In-Reply-To: <386789.rc2012424978@nixpkgs.nixlore.dev>
References: <386789@nixpkgs.nixlore.dev> <386789.rc2012424978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386789#discussion_r2012594819
X-GitHub-Login: tie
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

> instead of symlinking we could copy the executable.

Please see the referenced implementation. Plugins alongside the executable are used only if `IsPluginBundled` returns true.

https://github.com/pulumi/pulumi/blob/v3.150.0/sdk/go/common/workspace/plugins.go#L2202-L2210
https://github.com/pulumi/pulumi/blob/v3.150.0/sdk/go/common/workspace/plugins.go#L2063-L2073

In other cases, `bundledPath` is an empty string, so a result of `PATH` lookup is used.

That is, the suggested workaround in https://github.com/pulumi/pulumi/issues/14525#issuecomment-2322723229 and https://github.com/NixOS/nixpkgs/issues/376137 (i.e. copying instead of symlinking) does not work for plugins that are not bundled with the official distribution.

Instead, I think it’d be reasonable to support e.g. `filepath.SplitList(os.Getenv("PULUMI_BUNDLED_PLUGINS_PATH"))` lookup in Pulumi to override this behavior. But for now, the warning about `PATH` lookup is harmless.
