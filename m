From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Tue, 19 Nov 2024 17:25:01 +0000
Message-ID: <357152.c2486320942@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2486320942
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did a `sudo journalctl -b -p warning` in `tty3`, and [here's the file](https://github.com/user-attachments/files/17817061/crashlog.txt). I don't know how to read any of it though.

XWayland is repeatedly crashing in:

```console
          #8  0x00007fe66cf25506 disk_cache_has_key (libgallium-24.2.6.so + 0x125506)
          #9  0x00007fe66d2c1b07 can_skip_compile (libgallium-24.2.6.so + 0x4c1b07)
          #10 0x00007fe66d2c5375 _mesa_glsl_compile_shader (libgallium-24.2.6.so + 0x4c5375)
          #11 0x00007fe66d1fb20d _mesa_compile_shader.part.0 (libgallium-24.2.6.so + 0x3fb20d)
```

I found https://github.com/alacritty/alacritty/issues/7280 which seems to have a similar stack-trace, could you perhaps  use `coredumpctl list` to see the signal that the process crashed with? (Since that specifically involves SIGBUS)
