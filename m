From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sat, 04 Oct 2025 13:34:25 +0000
Message-ID: <369574.rc2403977327@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc2403892539@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc2403892539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2403977327
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder-ui.nix b/nixos/modules/programs/gpu-screen-recorder-ui.nix
> @@ -0,0 +1,46 @@
> [...]
> +  cfg = config.programs.gpu-screen-recorder-ui;
> +  package = cfg.package.override {
> +    inherit (config.security) wrapperDir;
> +  };
> +in
> +{
> +  options = {
> +    programs.gpu-screen-recorder-ui = {

My thinking is that `gpu-screen-recorder`/`gpu-screen-recorder-ui` are designed in a way to be independent of each other, so it makes sense to treat them as separate projects. The frontend could have very well been made by a different person, in which case it would feel weird to merge the options.
