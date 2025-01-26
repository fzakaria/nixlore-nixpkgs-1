From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jax: fix build on Darwin
Date: Sun, 26 Jan 2025 16:30:53 +0000
Message-ID: <376874.c2614494835@nixpkgs.nixlore.dev>
In-Reply-To: <376874@nixpkgs.nixlore.dev>
References: <376874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376874#issuecomment-2614494835
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage I don't understand why this is the case in this derivation, but there are multiple ways tests are disabled here, even for this same error. You correctly refer to lines 150-160. But the two lines just above my change are ALSO for the same error. So which one is the "better" way? Is it important? It strikes me that perhaps this derivation has to be cleaned up overall.
> 
> As for the link to the issue, I am not sure what you mean: the change includes a link to upstream report. (btw previous tests with the same error were disabled without reporting to upstream, sadly.)

Yes, valid concerns.
For python derivations, there are 3 ways to disable tests:
- `disabledTests = [ "test_name" ];` Disables all tests named `test_name`
- `disabledTestPaths = [ "tests/foo/test_file.py" ];` Disables all tests from this file
- `pytestFlagsArray = [ "--deselect tests/foo/test_file.py::TestClass::test_name" ];` disables a very specific test.

They each have pros and cons. Usually, only the first 2 are used.
The issue with `disabledTests` is when the test has a very generic name and we end up disabling several working tests in addition to the broken one.

In this case, what you have done is actually fine. Maybe it would deserve some cleaning. I didn't see that you added your test in a block already dedicated to the nanobind problem.
Also, we could maybe disable all the tests impacted by this nanobind problem at the same place.
What I suggest regarding the link to the issue is to move it below the comment about the nanobind failure.

Anyway, I'm fine with merging as is.
