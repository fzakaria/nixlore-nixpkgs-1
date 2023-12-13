From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mpvScripts: Add generic tests to all drvs
Date: Wed, 13 Dec 2023 22:05:22 +0000
Message-ID: <272088.rc1425933692@nixpkgs.nixlore.dev>
In-Reply-To: <272088.patch.764f54631c8f@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev> <272088.patch.764f54631c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088#discussion_r1425933692
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
> @@ -1,11 +1,63 @@
> [...]
> +    (drv.passthru.tests or {})
> +
> +    {
> +      scriptName-is-valid = runCommand "mpvScripts.${name}.passthru.tests.scriptName-is-valid" {
> +        meta.maintainers = with lib.maintainers; [ nicoo ];
> +        preferLocalBuild = true;
> +      } ''
> +        if [ -f "${fullScriptPath}" ] || [ -d "${fullScriptPath}" ]; then

```suggestion
        if [ -e "${fullScriptPath}" ]; then
```

This will also support symlinks
