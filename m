From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Add functions.escapeSystemdExecArg[s]
Date: Fri, 23 May 2025 15:35:10 +0000
Message-ID: <401680.rc2104847203@nixpkgs.nixlore.dev>
In-Reply-To: <401680.patch.6a29cc2ce884@nixpkgs.nixlore.dev>
References: <401680@nixpkgs.nixlore.dev> <401680.patch.6a29cc2ce884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401680#discussion_r2104847203
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/functions/default.nix b/pkgs/os-specific/linux/systemd/functions/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    replaceStrings [ "%" "$" ] [ "%%" "$$" ] (toJSON s);
> +
> +  /**
> +    Quotes a list of arguments into a single string for use in a Exec* line.
> +  */
> +  escapeSystemdExecArgs = concatMapStringsSep " " escapeSystemdExecArg;
> +in
> +# Instead of requiring v2, we can make this library conditional on the version as needed.

Maybe somehow point out this is not an explanatory comment but something that's open to discussion?
