From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Fri, 23 May 2025 15:35:52 +0000
Message-ID: <401680.rc2104849293@nixpkgs.nixlore.dev>
In-Reply-To: <401680.rc2063297243@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.rc2063297243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2104849293
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/functions/default.nix b/pkgs/os-specific/linux/systemd/functions/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  /**
> +    Quotes a list of arguments into a single string for use in a Exec* line.
> +  */
> +  escapeSystemdExecArgs = concatMapStringsSep " " escapeSystemdExecArg;
> +in
> +# Instead of requiring v2, we can make this library conditional on the version as needed.
> +assert systemd.interfaceVersion == 2;

The version stuff is explained here: https://github.com/NixOS/nixpkgs/pull/401680/files#diff-a284772b505bd573f834b58591d380128545257d9e02601dbe112548526c8710R872

We may want to refer to that so it's clearer?

```suggestion
# This is versioned together with systemd itself, to ensure compatibility for all invocations
assert systemd.interfaceVersion == 2;
```
