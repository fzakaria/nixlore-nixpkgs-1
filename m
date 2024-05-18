From: "ivan770" <ivan770@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overlay-based `/etc` build is failing when the system timezone is set
Date: Sat, 18 May 2024 14:40:59 +0000
Message-ID: <311125.c2118844793@nixpkgs.nixlore.dev>
In-Reply-To: <311125@nixpkgs.nixlore.dev>
References: <311125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311125#issuecomment-2118844793
X-GitHub-Login: ivan770
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's much more complicated than that.

The reason why `direct-symlink` exists is because some apps try to read the timezone name directly from the symlink path itself (https://github.com/NixOS/nixpkgs/commit/1b5e860f65607b4cc7de4b6b5db95460cf144526, https://github.com/openjdk/jdk/blob/b92bd671835c37cff58e2cdcecd0fe4277557d7f/src/java.base/unix/native/libjava/TimeZone_md.c#L95-L109).

While the solution above makes the provided system configuration build, Java applications will fallback to using UTC because they are unable to parse the timezone name from the generated symlink.
