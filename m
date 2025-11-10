From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Mon, 10 Nov 2025 21:01:10 +0000
Message-ID: <369574.rc2511957347@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc2403892539@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc2403892539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2511957347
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

Current `programs.gpu-screen-recorder`/`programs.gpu-screen-recorder-ui` modules are really only for the setuid wrappers, so an alternative frontend wouldn't have a reason to reuse it. Like in my mind, what you are suggesting would be akin to adding a `programs.ffmpeg.{vlc,mpv}.enable`.
