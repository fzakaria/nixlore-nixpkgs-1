From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] dotnet: november 2024 upgrades and infrastructure changes
Date: Mon, 18 Nov 2024 21:55:20 +0000
Message-ID: <355753.c2484212385@nixpkgs.nixlore.dev>
In-Reply-To: <355753@nixpkgs.nixlore.dev>
References: <355753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355753#issuecomment-2484212385
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GGG-KILLER do you have any logs for those failures? `whisper-ctranslate2` for example, builds locally for me, and isn't failing on hydra.

This all seems to be a result of `pre-commit` failing:
```
       For full logs, run 'nix log /nix/store/6agas29d8hbn70166fnk2r5vwgrqz7qz-pre-commit-4.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/plmm6rfjx0qhdwzw1dc8d0rd8gznny90-python3.11-asteroid-filterbanks-0.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pmara3wrf3bgfg0yissqncr0a5q7b6mw-python3.12-asteroid-filterbanks-0.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dgf6sdif34w6yy201nni6fk573jpkvdz-python3.11-pyannote-audio-3.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7fhxjf0mz7qghkpp4r0ix8c1qkkc0x6i-python3.12-pyannote-audio-3.3.1.drv' failed to build
run-test-writers-fsharp-no-nuget-deps.fsx> building '/nix/store/bipm7b12fjkqavv4s2j41bz1pdjpvzwf-run-test-writers-fsharp-no-nuget-deps.fsx.drv'
error: 1 dependencies of derivation '/nix/store/c0mhq810dirds3d25ag5pz5kzjyd61a6-whisper-ctranslate2-0.4.6.drv' failed to build
```
Which in turn failed because of a test (perhaps flaky?):
```
=================================== FAILURES ===================================
_______________________ test_install_pre_commit_and_run ________________________
[gw1] linux -- Python 3.12.7 /nix/store/px2nj16i5gc3d4mnw5l1nclfdxhry61p-python3-3.12.7/bin/python3.12
tempdir_factory = <tests.conftest.tempdir_factory.<locals>.TmpdirFactory object at 0x7fffe2ec6060>
store = <pre_commit.store.Store object at 0x7fffe2ec6090>

    def test_install_pre_commit_and_run(tempdir_factory, store):
        path = make_consuming_repo(tempdir_factory, 'script_hooks_repo')
        with cwd(path):
            assert install(C.CONFIG_FILE, store, hook_types=['pre-commit']) == 0
    
            ret, output = _get_commit_output(tempdir_factory)
>           assert ret == 0
E           assert 1 == 0

tests/commands/install_uninstall_test.py:160: AssertionError
----------------------------- Captured stdout call -----------------------------
pre-commit installed at .git/hooks/pre-commit
```
I'll try again, didn't even notice it finished since I just left it running and left to do something else 😅
