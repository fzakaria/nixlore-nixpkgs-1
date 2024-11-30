From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Sat, 30 Nov 2024 07:38:01 +0000
Message-ID: <350654.c2508872646@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2508872646
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This did not break `pkgsStatic.ruff`.

This was broken before:
```
$ git checkout 90c84a9^
$ nix build -f . pkgsStatic.ruff
error: builder for '/nix/store/nmhz2gw2y3p1zn47q8g74c5wf481q8z4-ruff-static-x86_64-unknown-linux-musl-0.7.0.drv' failed with exit code 101;
       last 10 log lines:
       >     rename_file
       >     search_path
       >     unix::changed_metadata
       >     unix::symlink_inside_workspace
       >     unix::symlink_target_outside_watched_paths
       >     unix::symlinked_module_search_path
       >
       > test result: FAILED. 0 passed; 20 failed; 1 ignored; 0 measured; 0 filtered out; finished in 0.02s
       >
       > error: test failed, to rerun pass `-p red_knot --test file_watching`
       For full logs, run 'nix log /nix/store/nmhz2gw2y3p1zn47q8g74c5wf481q8z4-ruff-static-x86_64-unknown-linux-musl-0.7.0.drv'.
```

How did you test this?
