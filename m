From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Wed, 26 Feb 2025 01:46:06 +0000
Message-ID: <383115.rc1970777332@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966457887@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966457887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1970777332
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -163,7 +163,7 @@ The Gradle setup hook accepts the following environment variables:
>    the package if `doCheck` is set to `true`. Defaults to `test`.
>  - `gradleUpdateTask` - the Gradle task (or tasks) to be used for

Because `--write-verification-metadata` isn't a task, it's a CLI flag. I think it makes sense to default this to `$gradleBuildTask $gradleCheckTask`, and add a separate `gradleUpdateFlags` env var that defaults to `--write-verification-metadata`. It would probably be a good idea to also add `gradleBuildFlags` and `gradleCheckFlags` for symmetry, that isn't super important for this PR but you can do it if you want.
