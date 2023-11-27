From: "lo-yak" <lo-yak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spotdl
Date: Mon, 27 Nov 2023 10:47:12 +0000
Message-ID: <270397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270397
X-GitHub-Login: lo-yak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build spotdl

### Build log

```
=========== 15 failed, 41 passed, 7 deselected, 6 warnings in 4.77s ============
/nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux/setup: line 1559: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/sqlncv0041gjzxpjpf129w06cdi4hj6j-spotdl-4.2.1.drv' failed with exit code 1;
       last 10 log lines:
       > FAILED tests/types/test_artist.py::test_artist_from_string - vcr.errors.CannotOverwriteExistingCassetteException: Can't overwrite existi...
       > FAILED tests/types/test_playlist.py::test_playlist_from_url - vcr.errors.CannotOverwriteExistingCassetteException: Can't overwrite existi...
       > FAILED tests/types/test_playlist.py::test_playlist_from_string - vcr.errors.CannotOverwriteExistingCassetteException: Can't overwrite existi...
       > FAILED tests/types/test_playlist.py::test_playlist_length - requests.exceptions.ConnectionError: HTTPSConnectionPool(host='accounts.spo...
       > FAILED tests/types/test_song.py::test_song_from_url - vcr.errors.CannotOverwriteExistingCassetteException: Can't overwrite existi...
       > FAILED tests/utils/test_github.py::test_get_status - requests.exceptions.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
       > FAILED tests/utils/test_github.py::test_check_for_updates - requests.exceptions.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
       > FAILED tests/utils/test_github.py::test_download_github_dir - requests.exceptions.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
       > =========== 15 failed, 41 passed, 7 deselected, 6 warnings in 4.77s ============
       > /nix/store/wr08yanv2bjrphhi5aai12hf2qz5kvic-stdenv-linux/setup: line 1559: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix-store -l /nix/store/sqlncv0041gjzxpjpf129w06cdi4hj6j-spotdl-4.2.1.drv'.
```

### Additional context

I just tried to install it, doing it from `configuration.nix` or `nix-shell -p` gives the same result. Let me know if I can provide more useful information.

### Notify maintainers

@dotlambda 

### Metadata

```
[andrea@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05pre552293.5a09cb4b393d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270397
