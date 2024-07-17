From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atlauncher: build from source
Date: Wed, 17 Jul 2024 09:10:15 +0000
Message-ID: <327592.c2232820032@nixpkgs.nixlore.dev>
In-Reply-To: <327592@nixpkgs.nixlore.dev>
References: <327592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327592#issuecomment-2232820032
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the build fails on `aarch64-linux`:
```
A problem occurred configuring root project 'ATLauncher'.
> Could not create task ':createExe'.
   > Could not create task of type 'Launch4jLibraryTask'.
      > Could not resolve all files for configuration ':launch4jBin'.
         > Could not find launch4j-3.50-workdir-linux.jar (net.sf.launch4j:launch4j:3.50).
           Searched in the following locations:
               https://repo.maven.apache.org/maven2/net/sf/launch4j/launch4j/3.50/launch4j-3.50-workdir-linux.jar
```

Wondering if I should revert to just getting the JAR and wrapping that instead of getting the EXE as well, since the latter breaks on one platform as of writing.
