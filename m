From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PulseAudio fails to start, breaks all system audio and Bluetooth
Date: Tue, 28 May 2024 12:52:50 +0000
Message-ID: <315344.c2135144814@nixpkgs.nixlore.dev>
In-Reply-To: <315344@nixpkgs.nixlore.dev>
References: <315344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315344#issuecomment-2135144814
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this might not be related to PulseAudio as it was correctly deactivated, but the problem persists regardless. PipeWire is also printing some weird logs:
```console
May 28 14:50:29 fettuccine systemd[1881]: Started PipeWire Multimedia Service.
░░ Subject: A start job for unit UNIT has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit UNIT has finished successfully.
░░ 
░░ The job identifier is 181.
May 28 14:50:29 fettuccine pipewire[2002]: mod.jackdbus-detect: Failed to receive jackdbus reply: org.freedesktop.DBus.Error.ServiceUnknown: The name org.jackaudio.service was not provided by any .service files
May 28 14:50:30 fettuccine pipewire[2002]: [0:00:20.150569705] [2002]  INFO IPAManager ipa_manager.cpp:143 libcamera is not installed. Adding '/nix/store/src/ipa' to the IPA search path
May 28 14:50:30 fettuccine pipewire[2002]: [0:00:20.150686282] [2002]  INFO Camera camera_manager.cpp:284 libcamera v0.2.0
May 28 14:50:58 fettuccine pipewire[2002]: mod.client-node: 0x5f6d974a6d20: unknown peer 0x5f6d974a7450 fd:81
May 28 14:51:26 fettuccine pipewire[2002]: mod.client-node: 0x5f6d97587d50: unknown peer 0x5f6d974d07c0 fd:81
May 28 14:51:28 fettuccine pipewire[2002]: mod.client-node: 0x5f6d9757ede0: unknown peer 0x5f6d97586c60 fd:81
```
