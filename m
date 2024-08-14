From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipu6: Don't build out-of-tree driver for kernels that have it
Date: Wed, 14 Aug 2024 09:13:58 +0000
Message-ID: <331747.c2288254492@nixpkgs.nixlore.dev>
In-Reply-To: <331747@nixpkgs.nixlore.dev>
References: <331747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331747#issuecomment-2288254492
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sent a bump for v4l2loopback https://github.com/NixOS/nixpkgs/pull/334573.

With this, at least the service doesn't crash anymore. If I select the loopback device in the browser, I see the following in the logs:

```
Aug 14 12:06:41 x1 pipewire[3035]: spa.v4l2: '/dev/video0' VIDIOC_REQBUFS Invalid argument
Aug 14 12:06:41 x1 pipewire[3035]: pw.port: 0x55625008def0: negotiate buffers on node: -22 (Invalid argument)
Aug 14 12:06:41 x1 pipewire[3035]: pw.port: 0x55625008def0: state ready -> error (can't negotiate buffers on port)
Aug 14 12:06:41 x1 pipewire[3035]: pw.link: (195.0.0 -> 351.0.0) allocating -> error (can't negotiate buffers on port) (error-ready)
```

The camera still doesn't work, but it feels like a step into the right direction.
