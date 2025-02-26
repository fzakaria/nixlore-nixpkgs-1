From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Wed, 26 Feb 2025 15:57:25 +0000
Message-ID: <383115.rc1971877195@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966457887@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966457887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1971877195
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -163,7 +163,7 @@ The Gradle setup hook accepts the following environment variables:
>    the package if `doCheck` is set to `true`. Defaults to `test`.
>  - `gradleUpdateTask` - the Gradle task (or tasks) to be used for

Oh good point @chayleaf! I think `gradleUpdateTask` should be kept, but it doesn't make sense to conflate CLI flags with tasks.

Like you mentioned from the [dependency verification docs](https://docs.gradle.org/8.5/userguide/dependency_verification.html), the default gradle task will be used if no task is provided.

I think it would make sense for the builder to be more explicit. Instead of letting gradle handle the default, we should use `$gradleBuildTask $gradleCheckTask` if `gradleUpdateTask` isn't defined (like you mentioned).

I'm not sure if it make sense to introduce a new `gradleUpdateFlags` that defaults to `--write-verification-metadata sha256` though. It would be confusing if defining flags stopped the verification file from being generated. Is there any reason why we'd want to exclude `--write-verification-metadata`? Maybe it should just be hard-coded?
