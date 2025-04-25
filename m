From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starpu: init at 1.4.7
Date: Fri, 25 Apr 2025 17:30:19 +0000
Message-ID: <384975.c2831019886@nixpkgs.nixlore.dev>
In-Reply-To: <384975@nixpkgs.nixlore.dev>
References: <384975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384975#issuecomment-2831019886
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One test fails on Darwin
```
FAIL: starpu_machine_display
============================

[starpu][_perf_model_add_dir] Warning: directory </nix/store/w1qd13nbpywl3sc6br7vdhwygpkbhcgc-starpu-1.4.7/share/starpu/perfmodels/sampling> as set by installation directory does not exist
[starpu][starpu_opencl_display_error] oops in _starpu_opencl_init (drivers/opencl/driver_opencl.c:204) ((null)) ... <Invalid value> (-30)
Assertion failed: (0), function starpu_opencl_report_error, file ../include/starpu_opencl.h, line 268.
[error] `./starpu_machine_display' killed with signal 6; test marked as failed
#Execution_time_in_seconds 0.799453 ./starpu_machine_display
FAIL starpu_machine_display (exit status: 1)
```
Probably the builder doesn't have a GPU attached? So the test should be disabled
