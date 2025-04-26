From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming-piper: allow w+x for onnxruntime
Date: Sat, 26 Apr 2025 20:33:39 +0000
Message-ID: <402111.c2832600766@nixpkgs.nixlore.dev>
In-Reply-To: <402111@nixpkgs.nixlore.dev>
References: <402111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402111#issuecomment-2832600766
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wyoming-piper runs piper (see comments below)

https://github.com/rhasspy/wyoming-piper/blob/21f9966dcc60f59512f5e49ef831f8e30b0f3b77/wyoming_piper/handler.py#L103-L108
```py
      # run piper -> exits directly with emty stdout and stderr "...Permission denied..."
      piper_proc = await self.process_manager.get_process(voice_name=voice_name)
     ...
      await piper_proc.proc.stdin.drain() 
      output_path = (await piper_proc.proc.stdout.readline()).decode().strip() # So, this is empty
      _LOGGER.debug(output_path) # So the logger logs an empty path which I also saw

  wav_file: wave.Wave_read = wave.open(output_path, "rb") # tries to open '' -> FileNotFound
...
  ```

Unfortunalty the stderr of piper is not logged, so I discovered this by running a piper in the preExec of the systemd module, and there I saw the ignored error
