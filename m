From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitnet: init at 0-unstable-2025-06-03
Date: Tue, 03 Mar 2026 09:33:29 +0000
Message-ID: <406745.r3881211944@nixpkgs.nixlore.dev>
In-Reply-To: <406745@nixpkgs.nixlore.dev>
References: <406745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406745#pullrequestreview-3881211944
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So, I have been reading carefully [setup_env.py](https://github.com/microsoft/BitNet/blob/8fd3412fbc9319f0764f82da6e9406c0323140f3/setup_env.py). These are my conclusions:
- The model you select must be among the ones in [the hardcoded list](https://github.com/microsoft/BitNet/blob/8fd3412fbc9319f0764f82da6e9406c0323140f3/setup_env.py#L13-L59).
- If the model is not quantized, it will be quantized according to `--quant-type` (this is inhibited in current code). Choices are:
  - i2_s (2-bit signed integer, interpolated quantization). High compression, more loss, multi-arch.
  - tl1 (Tensor Layout 1 - ARM64 optimized). Not so compressed, less loss, arm64-only.
  - tl2 (Tensor Layout 2 - x86_64 optimized). Like tl1, but for x86_64.
- Depending on the chosen model name1, it will add code for a pretuned kernel, or it will generate code for tl1 or tl2.

So the big problem is that, depending on the target model format, the binary will behave differently. Different binaries can run different models. But [it is really possible to run other models that share the same format as the one targeted at build time](https://github.com/microsoft/BitNet/discussions/377#discussioncomment-15953487), so hardcoding wrapping is IMHO a bad idea.

Current code is inhibiting the part that optimizes the model. Therefore, if we override `modelName` and `modelRepo` parameters, we won't (always) really have a working chatbot.

So, I see 2 options:
1. Remove `modelRepo` and keep things inhibited. The user will download the model later and run it with the derivation output. No need for wrapping, but the binary won't be able to play all models1, but at least we'll be able to play some and have a starting point for further enhancements.
2. Don't inhibit `prepare_model()` and produce another output in this derivation: `model`. So we optimize the model *and* the inferer, and we can get both separately from the derivation.

IMHO option 2 is better, but option 1 can be simpler for a 1st iteration of the package. So I let you choose.

I add some comments in case you want to implement option 2.

---

1: Interestingly, [`gen_code()` and `compile()` only actually use the model *name*](https://github.com/microsoft/BitNet/blob/8fd3412fbc9319f0764f82da6e9406c0323140f3/setup_env.py#L156-L216) for altering the produced binary. However, they get the name from the model dir found on disk, not from the model name passed with `--hf-repo`. So current code wouldn't allow selecting a different supported model that needs build-time quantization. Therefore, just changing `modelName` won't always optimize the binary to run it because we're inhibiting the part that would actually do that.
