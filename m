From: "zroug" <zroug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/alsa: rebirth from the ashes
Date: Thu, 09 Jan 2025 15:17:35 +0000
Message-ID: <337345.c2580540203@nixpkgs.nixlore.dev>
In-Reply-To: <337345@nixpkgs.nixlore.dev>
References: <337345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2580540203
X-GitHub-Login: zroug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm using PipeWire, but I still needed to enable the `hardware.alsa.enablePersistence` option.

This is because I have a USB sound device that requires manual configuration with the following command:

```shell
amixer -c MicroII sset Loudness off
```

Without this adjustment, the sound quality is terrible. I searched extensively but couldn't find a way to apply this setting directly through PipeWire or PulseAudio. Additionally, they don't seems to restore this setting automatically, which is why I relied on `hardware.alsa.enablePersistence = true`.

Now that this option is no longer available, do you have any ideas on how I can adjust my configuration?
