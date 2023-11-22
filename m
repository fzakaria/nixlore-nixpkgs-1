From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.torchlibrosa: add missing resampy dependency
Date: Wed, 22 Nov 2023 16:30:49 +0000
Message-ID: <268844.c1823097682@nixpkgs.nixlore.dev>
In-Reply-To: <268844@nixpkgs.nixlore.dev>
References: <268844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268844#issuecomment-1823097682
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure torchlibrosa really needs resampy. There are no explicit dependencies, so I think users should add resampy to their own environment.

librosa used to depend on resampy, but librosa 0.10 make it optional, and let user who need audio resample install resampy themself.

torchlibrosa needs audio resample, so it needs resampy now.
```
$ nix run nixpkgs#pianotrans -- pianotrans/test/cut_liszt.opus 
Queue: pianotrans/test/cut_liszt.opus
--------------------------------------------------------------------------------
Checkpoint path: /nix/store/s98wff9nmi99kjlsqs6llvl6dkx09qmv-python3.11-piano-transcription-inference-0.0.5/share/checkpoint.pth
Using cpu for inference.
Using CPU.
--------------------------------------------------------------------------------
Transcribe: pianotrans/test/cut_liszt.opus
Traceback (most recent call last):
  File "/nix/store/qm6g6d6i35gm7l1b9l74bang7zzgpy0f-pianotrans-1.0.1/lib/python3.11/site-packages/PianoTrans.py", line 35, in worker
    self.inference(file)
  File "/nix/store/qm6g6d6i35gm7l1b9l74bang7zzgpy0f-pianotrans-1.0.1/lib/python3.11/site-packages/PianoTrans.py", line 56, in inference
    (audio, _) = load_audio(audio_path, sr=sample_rate, mono=True)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/s98wff9nmi99kjlsqs6llvl6dkx09qmv-python3.11-piano-transcription-inference-0.0.5/lib/python3.11/site-packages/piano_transcription_inference/utilities.py", line 556, in load_audio
    y = audio.resample(y, orig_sr=sr_native, target_sr=sr, res_type=res_type)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/yvlzrvpcfag7v4k7dhmrmwxqpqd2jfn9-python3.11-librosa-0.10.1/lib/python3.11/site-packages/librosa/core/audio.py", line 677, in resample
    y_hat = resampy.resample(y, orig_sr, target_sr, filter=res_type, axis=axis)
            ^^^^^^^^^^^^^^^^
  File "/nix/store/4x1hkz5kff9nkvzarjb2mf7ipaym4lpy-python3.11-lazy-loader-0.3/lib/python3.11/site-packages/lazy_loader/__init__.py", line 111, in __getattr__
    raise ModuleNotFoundError(
ModuleNotFoundError: No module named 'resampy'

This error is lazily reported, having originally occured in
  File /nix/store/yvlzrvpcfag7v4k7dhmrmwxqpqd2jfn9-python3.11-librosa-0.10.1/lib/python3.11/site-packages/librosa/core/audio.py, line 32, in <module>

----> resampy = lazy.load("resampy")
--------------------------------------------------------------------------------
Queue finished.
--------------------------------------------------------------------------------
```
Do you think I should add resampy to piano-transcription-inference instead?
