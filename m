From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: init at 2025.4.1
Date: Mon, 24 Mar 2025 15:04:30 +0000
Message-ID: <388735.c2748443626@nixpkgs.nixlore.dev>
In-Reply-To: <388735@nixpkgs.nixlore.dev>
References: <388735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388735#issuecomment-2748443626
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everybody for your reviews and suggestion!

Two points remain to be clarified:
 1. What do do with the [weird liberal Apple license of cut-cross-entropy](https://github.com/apple/ml-cross-entropy/) as [discussed here](https://github.com/NixOS/nixpkgs/pull/388735#discussion_r2006205219) ?
 2. Most tests of `trl` require the download a small model from Huggingface.io . I experiment a bit with patching this but without success so far. Is this a requirement for this branch ?

My experiment for downloading the model from HuggingFace.io for `trl`:

```nix
testingModel = fetchgit {
    url = "https://huggingface.co/trl-internal-testing/tiny-Qwen2ForCausalLM-2.5";
    hash = "sha256-hiXT8T/rZriuUb+q0fDsG7crblGZe1HAWOBeC7KCRZE=";
    fetchLFS = true;
  };

  postPatch = ''
    # Avoid an ImportError due to /build/source/trl/trainer/alignprop_trainer.py executing
    # from ..models import DDPOStableDiffusionPipeline
    echo "from .modeling_sd_base import DDPOStableDiffusionPipeline" >> trl/models/__init__.py
  '';

  nativeCheckInputs = [
    unittestCheckHook
    diffusers
    parameterized
    pytest
  ];

  checkPhase = ''
    export HF_HUB_OFFLINE=1
    export TRANSFORMERS_OFFLINE=1
    export TRANSFORMERS_CACHE=$TMPDIR/hf-cache
    mkdir -p $TRANSFORMERS_CACHE
    mkdir -p $TRANSFORMERS_CACHE/models--trl-internal-testing--tiny-Qwen2ForCausalLM-2.5/
    cp -r ${testingModel} $TRANSFORMERS_CACHE/models--trl-internal-testing--tiny-Qwen2ForCausalLM-2.5

    pytest --ignore=tests/test_alignprop_trainer.py --ignore=tests/test_best_of_n_sampler.py --ignore=tests/test_sft_trainer.py -x
  '';
```
