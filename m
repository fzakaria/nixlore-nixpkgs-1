From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: piper-tts: Illegal instruction on RPI4
Date: Tue, 17 Jun 2025 23:31:41 +0000
Message-ID: <417684.c2982111553@nixpkgs.nixlore.dev>
In-Reply-To: <417684@nixpkgs.nixlore.dev>
References: <417684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417684#issuecomment-2982111553
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To the best of my knowledge nixpkgs doesn't have appropriate model files (correct me if I am wrong). These come from:

```nix
  piperVoice = {
    onnx = pkgs.fetchurl {
      url = "https://huggingface.co/rhasspy/piper-voices/resolve/main/en/en_GB/semaine/medium/en_GB-semaine-medium.onnx";
      hash = "sha256-1tq287kttD6j94x/INyOrbR6HxXYocnUUc88zSAaL2Y=";
      # hash = lib.fakeHash;
    };
    json = pkgs.fetchurl {
      url = "https://huggingface.co/rhasspy/piper-voices/raw/main/en/en_GB/semaine/medium/en_GB-semaine-medium.onnx.json";
      hash = "sha256-ZCXcuHhoQEO3fXcrFzrgBthqWDsRAwPt2ki4Q47O5e4=";
      # hash = lib.fakeHash;
    };
  };
```

The command I use is:

```nix
  pre_speech = pkgs.writeShellScript "pre-speech" ''
      ...
      echo "$*" | ${pkgs.piper-tts}/bin/piper --model ${cfg.voice.onnx_file} --config ${cfg.voice.json_file} --output_file "$tmp1"
      ...
    fi
  '';
```
