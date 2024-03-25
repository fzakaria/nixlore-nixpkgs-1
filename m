From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Budgie Extras: init at 1.8.0
Date: Mon, 25 Mar 2024 07:40:03 +0000
Message-ID: <298832.rc1537156035@nixpkgs.nixlore.dev>
In-Reply-To: <298832.patch.eaff7105eccd@nixpkgs.nixlore.dev>
References: <298832@nixpkgs.nixlore.dev> <298832.patch.eaff7105eccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298832#discussion_r1537156035
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/budgie/plugins/budgie-extras/mkBudgieExtrasPlugin.nix b/pkgs/desktops/budgie/plugins/budgie-extras/mkBudgieExtrasPlugin.nix
> @@ -0,0 +1,114 @@
> [...]
> +    fetchSubmodules = true;
> +    hash = "sha256-juPUs5qtY0Sqzh+AxuuWwJL34mL4t/bTbTFmfNg2JrY=";
> +  };
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      # FIXME: This points to the patch outPath, not the plugin's

In evolution-data-server we do https://github.com/NixOS/nixpkgs/blob/ea37b82acd5737fa9f250f1452afafc3903ba4f7/pkgs/desktops/gnome/core/evolution-data-server/default.nix#L73-L78
