From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Wed, 13 Dec 2023 22:09:41 +0000
Message-ID: <272088.rc1425937007@nixpkgs.nixlore.dev>
In-Reply-To: <272088.patch.764f54631c8f@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev> <272088.patch.764f54631c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088#discussion_r1425937007
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
> @@ -1,11 +1,63 @@
> [...]
> +        else
> +          echo "mpvScripts.\"${name}\" does not contain a script named \"${scriptName}\"" >&2
> +          exit 1
> +        fi
> +      '';
> +    }
> +
> +    (optionalAttrs (lib.filesystem.pathIsDirectory fullScriptPath) {

I don't think this is pure, and will always be false in pure eval mode, since it cannot be determined before `drv` has been built. Perhaps check if `scriptPath` ends with `.lua`?
