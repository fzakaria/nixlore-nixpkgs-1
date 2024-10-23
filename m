From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.157.5 -> 0.158.1
Date: Wed, 23 Oct 2024 21:03:27 +0000
Message-ID: <350753.c2433459553@nixpkgs.nixlore.dev>
In-Reply-To: <350753@nixpkgs.nixlore.dev>
References: <350753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350753#issuecomment-2433459553
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this introduces a new test that fails on macOS (I rebased this commit on staging-next):
```
      > running 21 tests
       > test zed::tests::test_bundled_settings_and_themes ... ok
       > 2024-10-23 21:01:37.210 zed-fb3636c1981e150b[47141:1148269] XType: Using static font registry.
       > test zed::tests::test_base_keymap ... ok
       > test zed::tests::test_disabled_keymap_binding ... ok
       > error: test failed, to rerun pass `--bin zed`
       >
       > Caused by:
       >   process didn't exit successfully: `/private/tmp/nix-build-zed-editor-0.158.1.drv-0/source/target/aarch64-apple-darwin/release/deps/zed-fb3636c1981e150b --test-threads=12 '--skip=zed::tests::test_window_edit_state_restoring_enabled'` (signal: 11, SIGSEGV: invalid memory reference)
       For full logs, run 'nix log /nix/store/207j70gzhwx02j87anbr9y6yi2qa2n8g-zed-editor-0.158.1.drv'.
```
Edit: I'll provide a PR once I figured out if this is consistent or not, and once master has been synced into staging-next again

Edit 2: on a second build it passed, I guess we'll have to wait how hydra reacts

https://github.com/user-attachments/assets/d1f412f9-ba64-4923-ae81-f32105a8eb02
