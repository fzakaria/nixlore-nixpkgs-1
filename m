From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder: fix systemd ExecStart
Date: Tue, 04 Mar 2025 15:09:43 +0000
Message-ID: <367548.rc1979655054@nixpkgs.nixlore.dev>
In-Reply-To: <367548.patch.1613c19b0853@nixpkgs.nixlore.dev>
References: <367548@nixpkgs.nixlore.dev> <367548.patch.1613c19b0853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367548#discussion_r1979655054
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -28,6 +28,10 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ package ];
> +
> +    systemd.packages = [ package ];

Apparently for the service to get picked up by NixOS, you should add a Wanted-By too, explicitly in Nix config, even if it exists in the package's systemd unit. Example: https://github.com/NixOS/nixpkgs/commit/5eee20f731a14fa141d4626327b9171ff34171c5
