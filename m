From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.keras: 3.2.1 -> 3.3.3
Date: Sat, 20 Jan 2024 13:21:14 +0000
Message-ID: <281128.c1902092886@nixpkgs.nixlore.dev>
In-Reply-To: <281128@nixpkgs.nixlore.dev>
References: <281128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281128#issuecomment-1902092886
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, some tests fail because of a weird behavior of Tensorflow:

Converting a `bfloat16` numpy array to a tensorflow tensor works fine...
```sh
✦ ❮ nix-shell \
    -p "python311.withPackages (p: with p; [tensorflow numpy])" \
    --run "python -c \"import numpy as np; import tensorflow as tf; tf.convert_to_tensor(np.array(0, dtype='bfloat16'))\""
2024-01-20 11:48:25.741139: I tensorflow/core/util/port.cc:110] oneDNN custom operations are on. You may see slightly different numerical results due to floating-point round-off errors from different computation orders. To turn them off, set the environment variable `TF_ENABLE_ONEDNN_OPTS=0`.
2024-01-20 11:48:25.783101: I tensorflow/core/platform/cpu_feature_guard.cc:182] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.
To enable the following instructions: SSE3 SSE4.1 SSE4.2 AVX AVX2 AVX512F AVX512_VNNI FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.
```
... unless `jax` is present in the derivation:
```sh
✦ ❯ nix-shell \
    -p "python311.withPackages (p: with p; [tensorflow numpy jax jaxlib])" \
    --run "python -c \"import numpy as np; import tensorflow as tf; tf.convert_to_tensor(np.array(0, dtype='bfloat16'))\""
2024-01-20 11:48:48.865795: I tensorflow/core/util/port.cc:110] oneDNN custom operations are on. You may see slightly different numerical results due to floating-point round-off errors from different computation orders. To turn them off, set the environment variable `TF_ENABLE_ONEDNN_OPTS=0`.
2024-01-20 11:48:48.894300: I tensorflow/core/platform/cpu_feature_guard.cc:182] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.
To enable the following instructions: SSE3 SSE4.1 SSE4.2 AVX AVX2 AVX512F AVX512_VNNI FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/fdsq6bbxqk5khbis28nc3h4v2cds9xp1-python3-3.11.7-env/lib/python3.11/site-packages/tensorflow/python/util/traceback_utils.py", line 153, in error_handler
    raise e.with_traceback(filtered_tb) from None
  File "/nix/store/fdsq6bbxqk5khbis28nc3h4v2cds9xp1-python3-3.11.7-env/lib/python3.11/site-packages/tensorflow/python/framework/constant_op.py", line 98, in convert_to_eager_tensor
    return ops.EagerTensor(value, ctx.device_name, dtype)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ValueError: Failed to convert a NumPy array to a Tensor (Unsupported numpy type: not a numpy type).
```
So this has nothing to do with `keras` itself.
