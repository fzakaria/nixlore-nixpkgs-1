From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpu-screen-recorder-ui: init at 1.12.2
Date: Sat, 04 Oct 2025 15:14:33 +0000
Message-ID: <369574.rc2404028237@nixpkgs.nixlore.dev>
In-Reply-To: <369574.rc2403892539@nixpkgs.nixlore.dev>
References: <369574@nixpkgs.nixlore.dev> <369574.rc2403892539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369574#discussion_r2404028237
X-GitHub-Login: timschumi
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

`gpu-screen-recorder-ui` assumes that it can call `gpu-screen-recorder` with very specific options, so that sounds highly dependent to me (and we are even setting `programs.gpu-screen-recorder.enabled` if `programs.gpu-screen-recorder-ui.enabled` is given). Further, even if someone makes a compatible third-party backend in the future then the contract would still feasibly be named `gpu-screen-recorder`, since that is what the compatibility is measured by.

Therefore, it would be reasonable to have everything in `programs.gpu-screen-recorder`, since there will be `programs.gpu-screen-recorder.package` to adjust the backend implementation and `programs.gpu-screen-recorder.ui.package` to adjust the frontend implementation (and the respective `enable` options, obviously).

That said, according to the derivation, `gpu-screen-recorder-ui` currently strictly depends on the `gpu-screen-recorder` derivation with no way of changing that, so any argument about them being any kind of independent is moot anyway.
