From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeplane: minor refactor, 1.11.8 -> 1.11.14
Date: Sun, 19 May 2024 20:48:27 +0000
Message-ID: <312940.c2119355510@nixpkgs.nixlore.dev>
In-Reply-To: <312940@nixpkgs.nixlore.dev>
References: <312940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312940#issuecomment-2119355510
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @TomaSajt Hope you don't mind me pinging you here, but since you're the only one I know doing some java. I tried to upgrade to 1.11.14, but got an issue with a dependency. If you could have a look, I'll be very grateful.

okio's naming has always been pretty weird in gradle, so we usually have some workarounds for it in packages that use it.

In this case, the original author of the okio patch was really thorough, making sure that they don't hard-code any version numbers. However it looks like okio has changed its naming system for later versions and the patch no longer works as expected.

Previously, we had to make a symlink for
`com/squareup/okio/okio/x.y.z/okio-jvm-x.y.z.jar` at `com/squareup/okio/okio/x.y.z/okio-x.y.z.jar`

however, now the original file that needs to be symlinked is in the `okio-jvm` directory, so we need to make a symlink for
`com/squareup/okio/okio-jvm/x.y.z/okio-jvm-x.y.z.jar` at `com/squareup/okio/okio/x.y.z/okio-x.y.z.jar`

So I rewrote the logic for the symlinking, and it's pretty short (I also changed the comment)
```sh
# com/squareup/okio/okio-jvm/x.y.z/okio-jvm-x.y.z.jar is expected to exist under com/squareup/okio/okio/x.y.z/okio-x.y.z.jar
while IFS="" read -r -d "" path; do
  ln -s "$path" ''${path//okio-jvm/okio}
done < <(find "$out" -type f -name 'okio-jvm-*.jar' -print0)
```
