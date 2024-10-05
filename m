From: "dec05eba" <dec05eba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Sat, 05 Oct 2024 20:17:22 +0000
Message-ID: <339874.rc1788686941@nixpkgs.nixlore.dev>
In-Reply-To: <339874.rc1788655836@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.rc1788655836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1788686941
X-GitHub-Login: dec05eba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -34,6 +40,36 @@ in {
> [...]
> +            -r "''${REPLAYDURATION:-30}" \
> +            -o "''${OUTPUTDIR:-%h/Videos}" \
> +            -df "''${MAKEFOLDERS:-no}" \
> +            $ADDITIONAL_ARGS \
> +            -cr "''${COLOR_RANGE:-limited}" \
> +            -keyint "''${KEYINT:-2}" \
> +            -restore-portal-session "''${RESTORE_PORTAL_SESSION:-yes}" \
> +            -encoder "''${ENCODER:-gpu}"

Using nix program options sounds better yeah. The systemd service file is simple and its more of an example of how to start recording at system startup.
