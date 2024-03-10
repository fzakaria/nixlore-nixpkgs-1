From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python310Packages.debugpy
Date: Sun, 10 Mar 2024 21:44:10 +0000
Message-ID: <285393.c1987372293@nixpkgs.nixlore.dev>
In-Reply-To: <285393@nixpkgs.nixlore.dev>
References: <285393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285393#issuecomment-1987372293
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `pytestFlagsArray = ["--timeout=0"];` reveals that a whole bunch of tests are timing out:
```
test_args
test_run
test_frame_eval
test_input
test_log_dir_env
test_redirect_output
test_stdin_not_patched
test_success_exitcodes
test_systemexit
test_with_no_output
```

Adding them to `disabledTests` fixes the build, however I have no idea why they are timing out, so blindly disabling them might not be the best idea.
