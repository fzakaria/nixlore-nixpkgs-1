From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Mon, 01 Jul 2024 22:01:27 +0000
Message-ID: <272380.rc1661582198@nixpkgs.nixlore.dev>
In-Reply-To: <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.patch.c12b2a0b196a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1661582198
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gradle.section.md b/doc/languages-frameworks/gradle.section.md
> @@ -0,0 +1,176 @@
> +# Gradle {#gradle}
> +
> +Gradle is a popular build tool for Java/Kotlin. Unfortunately, despite
> +its ubiquity, it has many poor design decisions. Because Gradle itself
> +doesn't offer reproducible builds in any meaningful way, nixpkgs has a
> +man-in-the-middle-proxy designed for intercepting Gradle web requests.

I agree with your assessment personally, but that said, it feels a little harsh to call out Gradle as having many poor design decisions inside the official NixOS documentation. What do you think about something a bit more neutral? I'm thinking of something along the lines of...

> Gradle is a popular build tool for Java/Kotlin. Gradle itself doesn't currently provide tools to make dependency resolution reproducible, so nixpkgs has a proxy designed for intercepting Gradle web requests to record dependencies so they can be restored in a reproducible fashion.

I hope of course that nobody (e.g. Gradle developers) would take this personally anyways, but to me it feels a bit nicer to go this way because:

- It leaves the door open for later improvement to add a specifier like "currently". I'm hopeful Gradle will improve with time, perhaps some of the design issues can be rectified, making this obsolete in the long run.
- It doesn't tell the reader how they should feel about this omission (that it is e.g. the result of poor design choices), it sticks to just the fact that it is an omission.

I hope this comment doesn't in and of itself come off wrong, it's just a personal feeling that I had when reading this PR.
