From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets: modernize and disable failing test
Date: Fri, 28 Feb 2025 09:06:44 +0000
Message-ID: <385592.rc1975060329@nixpkgs.nixlore.dev>
In-Reply-To: <385592.patch.75bddc6a8fb8@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev> <385592.patch.75bddc6a8fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592#discussion_r1975060329
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -162,6 +162,9 @@ python3Packages.buildPythonApplication {
>      "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_import"
>      # AssertionError: assert 0 == 117
>      "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_command"
> +    # AssertionError: Image written is not /build/source/test/rsrc/abbey-similar.jpg
> +    # https://github.com/beetbox/beets/pull/5650
> +    "test_accept_similar_art"

You know, I'd really prefer a patch here, as upstream's PR is definitely fixing this (I tested), and with a patch, on the next version bump we'd remove the patch and we'd the build will naturally continue to run this test; Whereas, with this disable the next version bumper might miss the fact this PR was merged and hence the test can be enabled again... Let's give upstream a few hours at least :pray: ? I don't see any reason they shouldn't merge that PR and hence provide us with a stable link to a patch..
