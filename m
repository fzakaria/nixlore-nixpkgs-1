From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whisperx: init at 3.3.2
Date: Sun, 27 Apr 2025 21:09:48 +0000
Message-ID: <383191.c2833641794@nixpkgs.nixlore.dev>
In-Reply-To: <383191@nixpkgs.nixlore.dev>
References: <383191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383191#issuecomment-2833641794
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, coming back to my earlier suggestion, of course whisperx has a cli interface, where the PATH wrapper works fine, but you can also use it just from python repl of course, and then you get the following:

    $ python3
    Python 3.12.8 (main, Dec  3 2024, 18:42:41) [GCC 13.3.0] on linux
    Type "help", "copyright", "credits" or "license" for more information.
    >>> import whisperx
    INFO:speechbrain.utils.quirks:Applied quirks (see `speechbrain.utils.quirks`): [disable_jit_profiling, allow_tf32, disable_cudnn_benchmarking]
    INFO:speechbrain.utils.quirks:Excluded quirks specified by the `SB_DISABLE_QUIRKS` environment (comma-separated list): []
    >>> import gc
    >>> device = "cuda"
    >>> audio_file = "some_file.webm"
    >>> compute_type = "float16"
    >>> model = whisperx.load_model("distil-large-v3", device, compute_type=compute_type)
    No language specified, language will be first be detected for each audio file (increases inference time).
    Lightning automatically upgraded your loaded checkpoint from v1.5.4 to v2.4.0. To apply the upgrade to your files permanently, run `python -m pytorch_lightning.utilities.upgrade_checkpoint ../../nix/store/v8290xifxb9pqpv7djpbrcl2r6xy5kyc-python3-3.12.8-env/lib/python3.12/site-packages/whisperx/assets/pytorch_model.bin`
    Model was trained with pyannote.audio 0.0.1, yours is 3.3.2. Bad things might happen unless you revert pyannote.audio to 0.x.
    Model was trained with torch 1.10.0+cu102, yours is 2.7.0. Bad things might happen unless you revert torch to 1.x.
    >>> audio = whisperx.load_audio(audio_file)
    Traceback (most recent call last):
      File "<stdin>", line 1, in <module>
      File "/nix/store/v8290xifxb9pqpv7djpbrcl2r6xy5kyc-python3-3.12.8-env/lib/python3.12/site-packages/whisperx/audio.py", line 61, in load_audio
        out = subprocess.run(cmd, capture_output=True, check=True).stdout
              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/99hl269v1igvjbp1znfk5jcarhzgy822-python3-3.12.8/lib/python3.12/subprocess.py", line 548, in run
        with Popen(*popenargs, **kwargs) as process:
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
      File "/nix/store/99hl269v1igvjbp1znfk5jcarhzgy822-python3-3.12.8/lib/python3.12/subprocess.py", line 1026, in __init__
        self._execute_child(args, executable, preexec_fn, close_fds,
      File "/nix/store/99hl269v1igvjbp1znfk5jcarhzgy822-python3-3.12.8/lib/python3.12/subprocess.py", line 1955, in _execute_child
        raise child_exception_type(errno_num, err_msg, err_filename)
    FileNotFoundError: [Errno 2] No such file or directory: 'ffmpeg'

so I would still suggest my approach is better
