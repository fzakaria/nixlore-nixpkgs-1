From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder: fix systemd ExecStart
Date: Tue, 04 Mar 2025 16:39:49 +0000
Message-ID: <367548.rc1979827795@nixpkgs.nixlore.dev>
In-Reply-To: <367548.rc1979655054@nixpkgs.nixlore.dev>
References: <367548@nixpkgs.nixlore.dev> <367548.rc1979655054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367548#discussion_r1979827795
X-GitHub-Login: js6pak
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

The systemd service is optional, the main use case of this nixos module is installing the setcap wrappers. So I don't think enabling the service by default makes sense.
And you likely want to change the default configuration anyway, here is how I used it[^1]

```nix
systemd.user.services.gpu-screen-recorder = {
  after = [ "graphical-session.target" ];
  partOf = [ "graphical-session.target" ];
  wantedBy = [ "graphical-session.target" ];

  environment = {
    WINDOW = "DP-2";
    CONTAINER = "mkv";
    QUALITY = "very_high";
    BITRATE_MODE = "qp";
    CODEC = "av1";
    AUDIO_CODEC = "opus";
    AUDIO_DEVICE = "default_output";
    SECONDARY_AUDIO_DEVICE = "default_input";
    FRAMERATE = "60";
    REPLAYDURATION = "60";
    OUTPUTDIR = "%h/Videos/Replays";
    MAKEFOLDERS = "no";
    COLOR_RANGE = "full";
  };
};
```

Ideally we would have declarative nixos module options for this, but yeah. 

[^1]: I've switched to [gpu-screen-recorder-ui](https://github.com/NixOS/nixpkgs/pull/369574) since then
