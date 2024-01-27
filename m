From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.celery: use xdist to speed up checkPhase
Date: Sat, 27 Jan 2024 18:47:33 +0000
Message-ID: <281426.c1913290168@nixpkgs.nixlore.dev>
In-Reply-To: <281426@nixpkgs.nixlore.dev>
References: <281426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281426#issuecomment-1913290168
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing additional failures:
```
error: builder for '/nix/store/qpc5pzl7dw5r7bb1qwcwpnhn9yhxkszv-python3.11-celery-5.3.6.drv' failed with exit code 1;
       last 10 log lines:
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > [Check if "stamped_headers" is not in {}] SUBFAIL t/unit/tasks/test_stamping.py::test_canvas_stamping::test_stamping_headers_in_options[stamped_canvas-canvas_workflow11-stamping_visitor0] - AssertionError
       > [Check if "stamped_headers" is not in {}] SUBFAIL t/unit/tasks/test_stamping.py::test_canvas_stamping::test_stamping_headers_in_options[stamped_canvas-canvas_workflow12-stamping_visitor0] - AssertionError
       > [Check if "stamped_headers" is not in {}] SUBFAIL t/unit/tasks/test_stamping.py::test_canvas_stamping::test_stamping_headers_in_options[stamped_canvas-canvas_workflow13-stamping_visitor0] - AssertionError
       > [Check if "stamped_headers" is not in {}] SUBFAIL t/unit/tasks/test_stamping.py::test_canvas_stamping::test_stamping_headers_in_options[stamped_canvas-canvas_workflow3-stamping_visitor0] - AssertionError
       > FAILED t/unit/tasks/test_stamping.py::test_canvas_stamping::test_stamping_with_replace[stamped_canvas-canvas_workflow3-stamping_visitor0] - assert False
       > = 5 failed, 3024 passed, 47 skipped, 3 xfailed, 51 warnings, 25707 subtests passed in 21.90s =
```
