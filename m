From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Sat, 19 Jul 2025 00:36:03 +0000
Message-ID: <401680.rc2217064051@nixpkgs.nixlore.dev>
In-Reply-To: <401680.rc2063297243@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.rc2063297243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2217064051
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

Or maybe `assertMsg` to make it more legible at the CLI layer?
