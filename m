From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Sun, 10 Dec 2023 02:06:32 +0000
Message-ID: <272088.rc1421671415@nixpkgs.nixlore.dev>
In-Reply-To: <272088.patch.764f54631c8f@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev> <272088.patch.764f54631c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088#discussion_r1421671415
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
> @@ -1,11 +1,64 @@
> [...]
> +      else
> +        echo "mpvScripts.\"${name}\" does not contain a script named \"${scriptName}\"" >&2
> +        exit 1
> +      fi
> +    '';
> +
> +    # TODO(nicoo): Avoid emitting the test for scripts that aren't dir-packaged
> +    single-main-in-script-dir = runCommand "mpvScripts.${name}.single-main-in-script-dir" {

```suggestion
    single-main-in-script-dir = runCommand "mpvScripts.${name}.passthru.tests.single-main-in-script-dir" {
```
