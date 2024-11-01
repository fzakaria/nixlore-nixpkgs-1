From: "nvimtor" <nvimtor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycurl: fix darwin build
Date: Fri, 01 Nov 2024 15:28:11 +0000
Message-ID: <351043.c2452071242@nixpkgs.nixlore.dev>
In-Reply-To: <351043@nixpkgs.nixlore.dev>
References: <351043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351043#issuecomment-2452071242
X-GitHub-Login: nvimtor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get 

```
error: builder for '/nix/store/dx2f4h2x3pmxh1lr7rnmqps3k4mp2wvr-python3.12-pycurl-7.45.3.drv' failed with exit code 2;
       last 30 log lines:
       > ERROR tests/post_test.py
       > ERROR tests/protocol_constants_test.py
       > ERROR tests/read_cb_test.py
       > ERROR tests/readdata_test.py
       > ERROR tests/relative_url_test.py
       > ERROR tests/reload_test.py
       > ERROR tests/reset_test.py
       > ERROR tests/resolve_test.py
       > ERROR tests/seek_cb_constants_test.py
       > ERROR tests/seek_cb_test.py
       > ERROR tests/setopt_lifecycle_test.py
       > ERROR tests/setopt_string_test.py
       > ERROR tests/setopt_test.py
       > ERROR tests/setopt_unicode_test.py
       > ERROR tests/share_test.py
       > ERROR tests/sockopt_cb_test.py
       > ERROR tests/ssh_key_cb_test.py
       > ERROR tests/subclass_test.py
       > ERROR tests/unset_range_test.py
       > ERROR tests/user_agent_string_test.py
       > ERROR tests/version_constants_test.py
       > ERROR tests/version_test.py
       > ERROR tests/weakref_test.py
       > ERROR tests/write_abort_test.py
       > ERROR tests/write_cb_bogus_test.py
       > ERROR tests/write_test.py
       > ERROR tests/write_to_stringio_test.py
       > ERROR tests/xferinfo_cb_test.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 59 errors during collection !!!!!!!!!!!!!!!!!!!
       > ================= 5 deselected, 1 warning, 59 errors in 0.55s ==================
       For full logs, run 'nix log /nix/store/dx2f4h2x3pmxh1lr7rnmqps3k4mp2wvr-python3.12-pycurl-7.45.3.drv'.
error: 1 dependencies of derivation '/nix/store/mmpsqdb4qdcm5zrz38qk7dyqrcw5v8dd-python3.12-nvchecker-2.15.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ibdzzz0z74cyn0bfh51ahffdw2qyxbih-nvfetcher-0.6.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qmlksm49gfcnbsc9xfrrxy9v5icbl5ci-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/glgl2qgyq8i6bygq2d8c6r362maysxxn-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mql2wpqm2l0wbbls0i7hfvp3slmyi70b-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2rrmljscshgn4fxd07lhf8zmnqykw55a-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1wf1cl87hs3nmigqhnz3jd0nfrbngn3k-nvfetcher-0.6.2.0-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yry2n7n32dg2xi23caqhks6lbp6xr6yf-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3qs30p19yzyk1fvr9509mdci7b43qkms-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lmzpxnhx1j4xsddk3qbcnaf56n7m37dm-activation-vitor.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9fzzir02l6g36azwkphwjrnmd06rbm3k-darwin-system-24.11.20241030.2d2a9dd+darwin5.683d0c4.drv' failed to build
```

after updating my flake. Is this what this PR is supposed to fix? I already tried adding an overlay:

```nix
(_: prev: {
  inherit (inputs.nixpkgs-staging-next.legacyPackages.${system}.python312Packages) pycurl;
})
```
