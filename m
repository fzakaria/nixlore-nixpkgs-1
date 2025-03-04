From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to lib.cmakeBool and lib.cmakeFeature
Date: Tue, 04 Mar 2025 02:45:40 +0000
Message-ID: <386865.r2655786705@nixpkgs.nixlore.dev>
In-Reply-To: <386865@nixpkgs.nixlore.dev>
References: <386865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386865#pullrequestreview-2655786705
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if this is an unpopular opinion but I don't see any benefit of the `lib.cmakeXXX` outside of when using a flag to toggle a boolean value.

```
"-DADLplug_USE_SYSTEM_FMT=ON"
```
is pretty self explanatory and really nothing is gained other than character count when calling the lib function.
```
(lib.cmakeBool "ADLplug_USE_SYSTEM_FMT" true)
```

the downside is possible mistakes in the script and making it harder to track changes using `git blame`.
