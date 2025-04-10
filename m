From: "Pleune" <Pleune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hypothesis: fix downstream flaky test failures
Date: Thu, 10 Apr 2025 12:48:10 +0000
Message-ID: <396831.c2792649810@nixpkgs.nixlore.dev>
In-Reply-To: <396831@nixpkgs.nixlore.dev>
References: <396831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396831#issuecomment-2792649810
X-GitHub-Login: Pleune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for figuring this out! converted into an overlay as below has solved my build failures until this is merged.

```nix
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (pyFinal: pyPrev: {
      hypothesis = pyPrev.hypothesis.overridePythonAttrs (old: {
        preCheck =
          (old.preCheck or "")
          + ''
            export HYPOTHESIS_PROFILE=ci
          '';

        disabledTests = (old.disabledTests or [ ]) ++ [
          "test_given_does_not_pollute_state"
          "test_find_does_not_pollute_state"
          "test_does_print_on_reuse_from_database"
          "test_prints_seed_only_on_healthcheck"
        ];

        setupHook = prev.writeText "setup-hook.sh" ''
          hypothesisActivateProfileForCI() {
            export CI=1
          }
          postHooks+=(hypothesisActivateProfileForCI)
        '';
      });
    })
  ];
```
