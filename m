From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beets: modernize and disable failing test
Date: Thu, 27 Feb 2025 17:12:11 +0000
Message-ID: <385592.rc1974014932@nixpkgs.nixlore.dev>
In-Reply-To: <385592.patch.75bddc6a8fb8@nixpkgs.nixlore.dev>
References: <385592@nixpkgs.nixlore.dev> <385592.patch.75bddc6a8fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385592#discussion_r1974014932
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -158,6 +161,8 @@ python3Packages.buildPythonApplication {
>      "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_import"
>      # AssertionError: assert 0 == 117
>      "test/plugins/test_autobpm.py::TestAutoBPMPlugin::test_command"
> +    # AssertionError: Image written is not /build/source/test/rsrc/abbey-similar.jpg
> +    "test_accept_similar_art"

Could we separate this build failure fix to a separate commit? Also note https://github.com/beetbox/beets/pull/5650 and https://github.com/NixOS/nixpkgs/issues/385389 . I'd like to wait a day or so for upstream to merge that PR.
