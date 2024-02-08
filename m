From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: non-deterministic java apps
Date: Thu, 08 Feb 2024 16:51:07 +0000
Message-ID: <278518.c1934535129@nixpkgs.nixlore.dev>
In-Reply-To: <278518@nixpkgs.nixlore.dev>
References: <278518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278518#issuecomment-1934535129
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking around on nixpkgs and it looks like `ant` actually does have a way to set the modification-time for the created jars. Here's the only example that's inside nixpkgs:
https://github.com/NixOS/nixpkgs/blob/daafb1238d6ce860e5318945979c8f2e25da31c8/pkgs/by-name/jo/jogl/package.nix#L80-L82
It's adding a fixed `modificationtime` attribute to the `jar` task.
Docs of the `jar` ant task: https://ant.apache.org/manual/Tasks/jar.html

After some more looking, it turns out that even the `jar` program itself has the `--date` argument.
```
jar --date="1980-01-01T00:00:02Z" --create Program.class > test.jar
```
This will create a jar file with all files inside having the set timestamp. Though this is not in the older versions of java. The first version to have this inside nixpkgs is `jdk17`. Not sure exactly which version added it because it is heavily underdocumented, but I found which commit added it: https://github.com/openjdk/jdk/commit/db68a0ce1ce152345320e70acb7e9842d2f1ece4

After some more searching, it looks like `gradle` also has something like this built in:
```
tasks.withType(AbstractArchiveTask) {
    preserveFileTimestamps = false
    reproducibleFileOrder = true
}
```

---
So, in conclusion, it looks like every major way of packaging has a built-in solution for fixed timestamps. I am a bit sad that I did not look into this more thoroughly earlier.
Still, I believe that having a hook, which works in all cases has its own merits, as it will allow us to avoid having to patch every java app.
