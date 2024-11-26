From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomacs-qt6: init (master + plugins)
Date: Tue, 26 Nov 2024 21:07:51 +0000
Message-ID: <359160.rc1859225277@nixpkgs.nixlore.dev>
In-Reply-To: <359160.patch.cf887a6a6373@nixpkgs.nixlore.dev>
References: <359160@nixpkgs.nixlore.dev> <359160.patch.cf887a6a6373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359160#discussion_r1859225277
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomacs-qt6/package.nix b/pkgs/by-name/no/nomacs-qt6/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    inherit (finalAttrs) rev;
> +    fetchSubmodules = withPlugins; # NOTE: changed to true to get plugins. Does this have side effects?
> +    hash = "sha256-kVRbebyVRXqsc+NfyaXl7h8o9Yk8vdxT3ENeWjCEG78=";
> +  };
> +
> +  # NOTE: fetch plugins as submodule (according to the docs it should work via .gitmodules)
> +  # https://github.com/nomacs/nomacs-plugins
> +  # How to _only_ get the plugins submodule? For now we just fetch all and delete everything else

You can retrieve more than one FOD in a derivation if you like
