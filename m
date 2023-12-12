From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.14.4_=E2=86=92_1.14.5?=
Date: Tue, 12 Dec 2023 15:42:26 +0000
Message-ID: <273584.c1852294745@nixpkgs.nixlore.dev>
In-Reply-To: <273584@nixpkgs.nixlore.dev>
References: <273584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273584#issuecomment-1852294745
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reasons I got less failures than the [last known](https://github.com/NixOS/nixpkgs/pull/225487#issuecomment-1501214003) run (have to extend the timeout in `testRunnerFlags`)

```
SUMMARY: total=50; passed=47; skipped=0; failed=3; user=924.9s; system=649.4s; maxrss=449104
FAIL: flatpak/test-history.sh.test (Child process exited with code 1)
FAIL: flatpak/test-prune.sh.test (Child process exited with code 1)
FAIL: flatpak/test-seccomp.sh.test (Child process exited with code 1)
```

Grepping `PASS`:

```
PASS: flatpak/test-summaries@user.wrap.test
PASS: flatpak/test-auth.sh.test
PASS: flatpak/test-http-utils.sh.test
PASS: flatpak/test-bundle@user.wrap.test
PASS: flatpak/test-sideload@system.wrap.test
PASS: flatpak/test-info@user.wrap.test
PASS: flatpak/testcommon.test
PASS: flatpak/test-extensions.sh.test
PASS: flatpak/test-repo@system.wrap.test
PASS: flatpak/test-default-remotes.sh.test
PASS: flatpak/test-run@system,nodeltas.wrap.test
PASS: flatpak/test-run@system-norevokefs,nodeltas.wrap.test
PASS: flatpak/test-config.sh.test
PASS: flatpak/test-run@system,deltas.wrap.test
PASS: flatpak/test-oci-registry@system.wrap.test
PASS: flatpak/test-summaries@system.wrap.test
PASS: flatpak/test-subset@system.wrap.test
PASS: flatpak/test-run@system-norevokefs,deltas.wrap.test
PASS: flatpak/test-instance.test
PASS: flatpak/test-update-portal@user.wrap.test
PASS: flatpak/test-oci-registry@user.wrap.test
PASS: flatpak/test-run@user,deltas.wrap.test
PASS: flatpak/test-info@system.wrap.test
PASS: flatpak/test-context.test
PASS: flatpak/test-subset@user.wrap.test
PASS: flatpak/test-update-portal@system.wrap.test
PASS: flatpak/testlibrary.test
PASS: flatpak/test-exports.test
PASS: flatpak/test-repo@user,oldsummary.wrap.test
PASS: flatpak/test-run@user,nodeltas.wrap.test
PASS: flatpak/test-bundle@system.wrap.test
PASS: flatpak/test-update-remote-configuration@newsummary.wrap.test
PASS: flatpak/test-repo@system-norevokefs.wrap.test
PASS: flatpak/test-bundle@system-norevokefs.wrap.test
PASS: flatpak/test-build-update-repo.sh.test
PASS: flatpak/test-basic.sh.test
PASS: flatpak/test-override.sh.test
PASS: flatpak/test-repo@system,oldsummary.wrap.test
PASS: flatpak/test-unused.sh.test
PASS: flatpak/test-sideload@user.wrap.test
PASS: flatpak/test-oci.sh.test
PASS: flatpak/test-completion.sh.test
PASS: flatpak/test-repair.sh.test
PASS: flatpak/test-update-remote-configuration@oldsummary.wrap.test
PASS: flatpak/test-repo@user.wrap.test
PASS: flatpak/test-portal.test
PASS: flatpak/test-metadata-validation.sh.test
```
