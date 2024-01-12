From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] unstableGitUpdater: Use stableVersion, update to new format, offer hardcoded 0 version
Date: Fri, 12 Jan 2024 20:14:09 +0000
Message-ID: <280501.rc1450887040@nixpkgs.nixlore.dev>
In-Reply-To: <280501.r1818966581@nixpkgs.nixlore.dev>
References: <280501@nixpkgs.nixlore.dev> <280501.r1818966581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280501#discussion_r1450887040
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
> @@ -38,6 +38,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    passthru.updateScript = unstableGitUpdater {
>      branch = "py3";
> +    hardcodeZeroVersion = true; # tags are "release_x_y_z" which requires more logic in unstableGitUpdater to convert, last release was 0.4.0 in 2014

This *could* be an argument for some logic in `unstableGitUpdater` itself to convert the tag based on a requested *thing* (pattern, code, whatever) into a regular `major[.minor[.patch]][whatever]`, but that is likely overkill (or at least, way more than what my energy levels permit me to do).

Maybe something like what `goperf` does where it first runs `unstableGitUpdater`, followed by some more code to update further things? The regular updater could write `x_y_z-unstable-YYY-MM-DD`, and the extra code could fix it up into `x.y.z-unstable-YYYY-MM-DD`?

Also, the `py3` branch seems to have been deleted so this still doesn't work, but I'm not sure what it should point at.
