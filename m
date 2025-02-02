From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sun, 02 Feb 2025 20:44:55 +0000
Message-ID: <376129.rc1938576088@nixpkgs.nixlore.dev>
In-Reply-To: <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.patch.72395f05c53e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938576088
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/default.nix b/pkgs/development/python-modules/torcheval/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +    substituteInPlace tests/metrics/window/test_mean_squared_error.py \
> +      --replace-fail "torch.cat(update_weight[-2:], dim=0)," "sample_weight=torch.cat(update_weight[-2:], dim=0)," \
> +      --replace-fail "torch.cat(update_weight, dim=0)," "sample_weight=torch.cat(update_weight, dim=0),"
> +
> +    # numpy's `np.NAN` was changed to `np.nan` when numpy 2 was released
> +    substituteInPlace tests/metrics/classification/test_accuracy.py tests/metrics/functional/classification/test_accuracy.py \
> +      --replace-fail "np.NAN" "np.nan"
> +  '';

```suggestion
  postPatch =
    # sklearn's confusion matrix's `normalize` keyword argument does not support "none".
    # However, None and "none" appear twice in this test; The only missing case is "all".
    ''
      substituteInPlace tests/metrics/functional/classification/test_confusion_matrix.py \
        --replace-fail 'input, target, num_classes, normalize="none"' 'input, target, num_classes, normalize="all"'
    ''
    # sklearn's mean squared error requires naming `sample_weight` due to the asterisk in
    # mean_squared_error(y_true, y_pred, *, sample_weight=None, ...)
    #                                   ^^^
    + ''
      substituteInPlace tests/metrics/window/test_mean_squared_error.py \
        --replace-fail "torch.cat(update_weight[-2:], dim=0)," "sample_weight=torch.cat(update_weight[-2:], dim=0)," \
        --replace-fail "torch.cat(update_weight, dim=0)," "sample_weight=torch.cat(update_weight, dim=0),"
    ''
    # numpy's `np.NAN` was changed to `np.nan` when numpy 2 was released
    + ''
      substituteInPlace tests/metrics/classification/test_accuracy.py tests/metrics/functional/classification/test_accuracy.py \
        --replace-fail "np.NAN" "np.nan"
    '';
```
I'm not asking you to change this, but keep in mind that it is better to keep comments out of nix strings.
It allows changing them without the need to rebuild anything.
