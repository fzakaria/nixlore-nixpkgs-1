From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions-docs: new packages should be in own directory
Date: Tue, 11 Feb 2025 22:04:37 +0000
Message-ID: <381228.rc1951673540@nixpkgs.nixlore.dev>
In-Reply-To: <381228.patch.02fa7b134b3d@nixpkgs.nixlore.dev>
References: <381228@nixpkgs.nixlore.dev> <381228.patch.02fa7b134b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381228#discussion_r1951673540
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/README.md b/pkgs/applications/editors/vscode/extensions/README.md
> @@ -5,7 +5,7 @@
>  * Extensions are named in the **lowercase** version of the extension's unique identifier. Which is found on the marketplace extension page, and is the name under which the extension is installed by VSCode under `~/.vscode`.
>    Extension location should be: ${lib.strings.toLower mktplcRef.publisher}.${lib.string.toLower mktplcRef.name}
>  
> -* Move extension to a discrete directory whenever the extension needs extra parameters/packages (at top of the file) or other files (such as patches, update script, components). Global index file parameters/packages should be utilities shared by many extensions. Extension specific parameters/packages should not be in the global index page.
> +* By default, extensions should be added in a discrete directory with the directory named according to the above convention. Most extension directories will contain a single `default.nix` file, but some may contain additional files for patches, update scripts, or other components. With the new default.nix file inside a directory, the global index file should be updated to include a `callPackage`. Extensions that are placed in a directory will automatically be checked for updates by rryan-tm.

I don't think we should mention the update bot here.
