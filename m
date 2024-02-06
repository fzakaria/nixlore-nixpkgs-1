From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.26.2
Date: Tue, 06 Feb 2024 06:24:31 +0000
Message-ID: <286658.c1928861963@nixpkgs.nixlore.dev>
In-Reply-To: <286658@nixpkgs.nixlore.dev>
References: <286658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286658#issuecomment-1928861963
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a draft because I'm running into some difficulties to package it. I solved lots of errors, but the program still not builds. Currently it errors with:
```
<=============> 100% CONFIGURING [47s]> IDLELoaded lock state for configuration ':pkl-cli:runtimeClasspath'

FAILURE: Build failed with an exception.

* What went wrong:
Could not determine the dependencies of task ':pkl-cli:shadowJar'.
> Could not resolve all dependencies for configuration ':pkl-cli:runtimeClasspath'.
   > Did not resolve 'com.github.ajalt.clikt:clikt-jvm:3.5.1' which is part of the dependency lock state
```
The code seems to be downloading this dependency. The problem seems to be that this task, for some reason, is not using the local repo.
