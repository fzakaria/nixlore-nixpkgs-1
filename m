From: "britter" <britter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: Drop init-deps.gradle script
Date: Thu, 27 Feb 2025 09:07:24 +0000
Message-ID: <383115.rc1973169150@nixpkgs.nixlore.dev>
In-Reply-To: <383115.rc1966457887@nixpkgs.nixlore.dev>
References: <383115@nixpkgs.nixlore.dev> <383115.rc1966457887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383115#discussion_r1973169150
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -163,7 +163,7 @@ The Gradle setup hook accepts the following environment variables:
>    the package if `doCheck` is set to `true`. Defaults to `test`.
>  - `gradleUpdateTask` - the Gradle task (or tasks) to be used for

@chayleaf @kira-bruneau I'd like to clarify the behavior of `--write-dependency-metadata`. It will resolve any dependencies, no matter which tasks are requested on the command line. That's why you usually run it without specifying a task, which will then run the default task, which is `help` if you've not configured to be something else. I'm strongly against running `$gradleBuildTask` and/or `$gradleCheckTask` because it will take way longer.

I think it makes sense to make sure it runs help, in case a project has the default task configured to something expensive. If we change the default of `gradleUpdateTask` to `help --write-dependency-metadata sha256` it makes sense again to call it `gradleUpdateTask`.
