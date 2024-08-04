From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipu6: Don't build out-of-tree driver for kernels that have it
Date: Sun, 04 Aug 2024 13:28:48 +0000
Message-ID: <331747.c2267543817@nixpkgs.nixlore.dev>
In-Reply-To: <331747@nixpkgs.nixlore.dev>
References: <331747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331747#issuecomment-2267543817
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I was just about to test this out, but unfortunately `v4l2-relayd-ipu6.service` doesn't seem to come up again:

```

× v4l2-relayd-ipu6.service - Streaming relay for v4l2loopback using GStreamer
     Loaded: loaded (/etc/systemd/system/v4l2-relayd-ipu6.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Sun 2024-08-04 16:25:50 EEST; 1min 58s ago
 Invocation: 0e2c6407e7fb490b964a120dc6c3215a
    Process: 69115 ExecStartPre=/nix/store/qhbqvknp0b1a330f4kbkjnq3smij1hbb-unit-script-v4l2-relayd-ipu6-pre-start/bin/v4l2-relayd-ipu6-pre-start (code=exited, status=1/FAILURE)
    Process: 69126 ExecStopPost=/nix/store/zv3qyvvkv82a9dg59261yjzm2c8jrr3i-unit-script-v4l2-relayd-ipu6-post-stop/bin/v4l2-relayd-ipu6-post-stop (code=exited, status=1/FAILURE)

Aug 04 16:25:50 x1 systemd[1]: v4l2-relayd-ipu6.service: Scheduled restart job, restart counter is at 5.
Aug 04 16:25:50 x1 systemd[1]: v4l2-relayd-ipu6.service: Start request repeated too quickly.
Aug 04 16:25:50 x1 systemd[1]: v4l2-relayd-ipu6.service: Failed with result 'exit-code'.
Aug 04 16:25:50 x1 systemd[1]: Failed to start Streaming relay for v4l2loopback using GStreamer.
```

Looking at the logs, maybe the naming did change, or this is otherwise incompatible? How do I test this?
