From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.hypothesis: HealthCheck.too_slow causes spurious test failures
Date: Thu, 27 Mar 2025 22:55:16 +0000
Message-ID: <393637.c2759730450@nixpkgs.nixlore.dev>
In-Reply-To: <393637@nixpkgs.nixlore.dev>
References: <393637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393637#issuecomment-2759730450
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thanks for the link. It seems they never got around to implementing a CI check, as far as I can tell. I have this little snippet I use in a few packages. I'm not 100% certain it fixes the health check issue, but `deadline=None` and `derandomize=True` already help quite a bit with some test suites.
```nix
  # fix Hypothesis timeouts
  preCheck = ''
    echo >> tests/conftest.py <<EOF

    import hypothesis

    hypothesis.settings.register_profile(
      "ci",
      deadline=None,
      print_blob=True,
      derandomize=True,
    )
    EOF
  '';

  pytestFlagsArray = [
    "tests"
    "--hypothesis-profile"
    "ci"
  ];
```
So, to fix this issue I would suggest patching Hypothesis to:

1. always provide such a profile
2. use the profile automatically, if some env variable is set (this is simpler than modifying pytestFlagsArray, and more easily generalized to different CI environments)

I'll try to get that done upstream first.
