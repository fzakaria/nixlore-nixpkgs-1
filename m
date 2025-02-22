From: "louis-thevenet" <louis-thevenet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yek: 0.16.0 -> 0.21.0
Date: Sat, 22 Feb 2025 07:34:06 +0000
Message-ID: <380294.rc1966464799@nixpkgs.nixlore.dev>
In-Reply-To: <380294.rc1962353305@nixpkgs.nixlore.dev>
References: <380294@nixpkgs.nixlore.dev> <380294.rc1962353305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380294#discussion_r1966464799
X-GitHub-Login: louis-thevenet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yek/package.nix b/pkgs/by-name/ye/yek/package.nix
> @@ -36,6 +36,7 @@ rustPlatform.buildRustPackage {
>      "--skip=priority_tests::test_get_recent_commit_times_empty_repo"
>      "--skip=priority_tests::test_get_recent_commit_times_with_git"
>      "--skip=priority_tests::test_get_recent_commit_times_git_failure"
> +    "--skip=lib_tests::test_serialize_repo_sort_order"

I believe it's related to the `tempfile` crate, it fails to create a temp directory in the test env. It could also be related to not having Git in the environment but I did try to add it and it still failed.
