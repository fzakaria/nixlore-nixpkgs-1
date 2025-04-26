From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sat, 26 Apr 2025 15:48:09 +0000
Message-ID: <383191.c2832338060@nixpkgs.nixlore.dev>
In-Reply-To: <383191@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#issuecomment-2832338060
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinkb thanks for your comment; version 3.3.2 was released without an `onnxruntime` entry in the `requirements.txt`, so I've decided tried to take a crack at it again.

The build initially fails with
```
> Checking runtime dependencies for whisperx-3.3.2-py3-none-any.whl
>   - faster-whisper==1.1.0 not satisfied by version 1.1.1
```

I've relaxed the dependency, as the main branch has done (`>= 1.1.1`), and produced a working sample, which I've attached below.

The only thing that still irks me is this output, I suppose I'll have to investigate this further.
```
objc[55197]: Class AVFFrameReceiver is implemented in both /nix/store/bjii07qpc3dnqf9qx2ynpkfrb4qsscn7-ffmpeg-full-6.1.2-lib/lib/libavdevice.60.3.100.dylib (0x14e31cc58) and /nix/store/z679skzki42f92zb6l57c0n50aazv91z-ffmpeg-headless-7.1.1-lib/lib/libavdevice.61.3.100.dylib (0x3194007a0). One of the two will be used. Which one is undefined.
objc[55197]: Class AVFAudioReceiver is implemented in both /nix/store/bjii07qpc3dnqf9qx2ynpkfrb4qsscn7-ffmpeg-full-6.1.2-lib/lib/libavdevice.60.3.100.dylib (0x14e31cca8) and /nix/store/z679skzki42f92zb6l57c0n50aazv91z-ffmpeg-headless-7.1.1-lib/lib/libavdevice.61.3.100.dylib (0x3194007f0). One of the two will be used. Which one is undefined.
``` 

Do you have a GPU with which you could test the package with `torch.cudaSupport` enabled? 

https://github.com/user-attachments/assets/803187dd-3e69-4911-aa4f-2ffe4216ee46
