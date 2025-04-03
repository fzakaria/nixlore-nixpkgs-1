From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages: prevent incorrect package definitions
Date: Thu, 03 Apr 2025 10:17:19 +0000
Message-ID: <394838.rc2026674227@nixpkgs.nixlore.dev>
In-Reply-To: <394838.rc2026614928@nixpkgs.nixlore.dev>
References: <394838@nixpkgs.nixlore.dev> <394838.rc2026614928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394838#discussion_r2026674227
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -33,6 +33,31 @@ in
>    ### Deprecated aliases - for backward compatibility
>  
>  mapAliases ({
> +  # Prevent incorrect Python packaging attempts.
> +  # Note: `{ python3, python3Packages, ... }: with python3Packages; [ ... python3 ]` still works, since `with` has lower priority.
> +  pythonPackages = throw "do not use pythonPackages when building Python packages, specify each used package as a separate argument"; # do not remove

Not sure what you mean. This only breaks stuff like `python3.pkgs.pythonPackages`, in that case you can just use `python3.pkgs` instead.
If you have a specific example please elaborate.
