From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk22: add updateScript
Date: Sun, 26 May 2024 16:12:38 +0000
Message-ID: <306616.rc1615258096@nixpkgs.nixlore.dev>
In-Reply-To: <306616.rc1615234586@nixpkgs.nixlore.dev>
References: <306616@nixpkgs.nixlore.dev> <306616.rc1615234586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1615258096
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/JavaGetVersion.java b/pkgs/development/compilers/openjdk/JavaGetVersion.java
> @@ -0,0 +1,8 @@
> +

Two reasons:
- The update script uses https://docs.oracle.com/en/java/javase/22/docs/api/java.base/java/lang/Runtime.Version.html to parse and compare versions. It makes more sense to reuse that instead of re-implementing that logic on other languages, particularly since the Java version schema could be more complex than expected: https://openjdk.org/jeps/223
- I expect Java developers to be more interested in maintaining the updater script. I think it's fair to write the script in a language more familiar to them.
