From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: implement a secret vars store in nixpkgs
Date: Sun, 26 Jan 2025 11:16:03 +0000
Message-ID: <370444.rc1929721746@nixpkgs.nixlore.dev>
In-Reply-To: <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
References: <370444@nixpkgs.nixlore.dev> <370444.patch.e8a6fef87516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370444#discussion_r1929721746
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/vars/on-machine-backend.nix b/nixos/modules/system/vars/on-machine-backend.nix
> @@ -0,0 +1,140 @@
> [...]
> +      '') sortedGenerators}
> +    '';
> +  };
> +in
> +{
> +  options.vars.settings.on-machine = {
> +    enable = lib.mkEnableOption "Enable on-machine vars backend";
> +    fileLocation = lib.mkOption {

nit: This is a weird name for me. It sounds like it's for the location of a file, but it's actually for the location of a directory of files. Perhaps `varsLocation` or `varFilesLocation`?
