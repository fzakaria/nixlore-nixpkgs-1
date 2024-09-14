From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pylance: skip failing tests on darwin
Date: Sat, 14 Sep 2024 17:21:36 +0000
Message-ID: <341866.c2351067708@nixpkgs.nixlore.dev>
In-Reply-To: <341866@nixpkgs.nixlore.dev>
References: <341866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341866#issuecomment-2351067708
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it was already failing on `x86_64-darwin` before the `aarch64-darwin` breakage that this PR originally targeted.

```
============================= test session starts ==============================
platform darwin -- Python 3.12.5, pytest-8.3.2, pluggy-1.5.0
rootdir: /private/tmp/nix-build-python3.12-pylance-0.17.0.drv-0/source/python
configfile: pyproject.toml
collected 295 items / 8 deselected / 3 skipped / 287 selected                  

test_arrow.py ...........s..                                             [  4%]
test_datagen.py .s                                                       [  5%]
test_dataset.py ........................................................ [ 25%]
...................................                                      [ 37%]
test_debug.py ....                                                       [ 38%]
test_f16.py .                                                            [ 39%]
test_file.py ..................                                          [ 45%]
test_filter.py ..........                                                [ 48%]
test_fragment.py .............                                           [ 53%]
test_hnsw.py .                                                           [ 53%]
test_indices.py ...sss.Fatal Python error: Fatal Python error: Illegal instructionIllegal instruction



Thread 0xThread 0x0000000200bf02400000000200bf0240 (most recent call first):
 (most recent call first):
  File "/nix/store/wiiccrs0vd1qbh4j6ki9p40xmamsjix3-python3.12-pylance-0.17.0/lib/python3.12/site-packages/lance/indices.py", line 237 in train_ivf
  File /nix/store/9fiaang9cy551rxgsdh0ii9p47ws0bn7-pytest-check-hook/nix-support/setup-hook: line 53: 62902 Illegal instruction: 4  /nix/store/ks8acr22s4iggnmvxydm5czl30racy32-python3-3.12.5/bin/python3.12 -m pytest -k "not test_convert_int_tensors and not test_ground_truth and not test_index_cast_centroids and not test_index_with_no_centroid_movement and not test_iter_filter and not test_iter_over_dataset_fixed_shape_tensor and not test_iter_over_dataset_fixed_size_lists"
```
