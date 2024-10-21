From: "svrana" <svrana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-web: 1.1.10 -> 1.1.100-unstable-2024-10-21
Date: Mon, 21 Oct 2024 16:22:53 +0000
Message-ID: <350275.c2427146043@nixpkgs.nixlore.dev>
In-Reply-To: <350275@nixpkgs.nixlore.dev>
References: <350275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350275#issuecomment-2427146043
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still failing some tests. Not sure what to do here.

 default_tz is coming from django.utils import timezone, timezone = timezone.get_current_timezone()

❯ nix build .#python312Packages.graphite-web
error: builder for '/nix/store/hhz6lx4xz3ck302svq0q0lld4a2bvhcp-python3.12-graphite-web-1.1.10-unstable-2024-10-21.drv' failed with exit code 1;
       last 25 log lines:
       >
       > ======================================================================
       > ERROR: test_should_return_absolute_time_short (tests.test_attime.parseATTimeTestNow.test_should_return_absolute_time_short)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/source/webapp/tests/test_attime.py", line 480, in test_should_return_absolute_time_short
       >     expected_time = self.default_tz.localize(datetime.strptime(time_string,'%H:%M%Y%m%d'))
       >                     ^^^^^^^^^^^^^^^^^^^^^^^^
       > AttributeError: 'zoneinfo.ZoneInfo' object has no attribute 'localize'
       >
       > ======================================================================
       > ERROR: test_should_return_current_time (tests.test_attime.parseATTimeTestNow.test_should_return_current_time)
       > ----------------------------------------------------------------------
       > Traceback (most recent call last):
       >   File "/build/source/webapp/tests/test_attime.py", line 517, in test_should_return_current_time
       >     expected_time = self.default_tz.localize(datetime.strptime("11:00_20171013", '%H:%M_%Y%m%d'))
       >                     ^^^^^^^^^^^^^^^^^^^^^^^^
       > AttributeError: 'zoneinfo.ZoneInfo' object has no attribute 'localize'
       >
       > ----------------------------------------------------------------------
       > Ran 928 tests in 5.596s
       >
       > FAILED (errors=7, skipped=4, expected failures=1)
       > Destroying test database for alias 'default'...
       > Removed temporary directory: /build/graphite-test-vn7u8jeo
       For full logs, run 'nix log /nix/store/hhz6lx4xz3ck302svq0q0lld4a2bvhcp-python3.12-graphite-web-1.1.10-unstable-2024-10-21.drv'.
