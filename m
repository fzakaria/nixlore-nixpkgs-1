From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to generate lock file when building Android app with gradle
Date: Tue, 07 Oct 2025 19:38:45 +0000
Message-ID: <365086.c3378453066@nixpkgs.nixlore.dev>
In-Reply-To: <365086@nixpkgs.nixlore.dev>
References: <365086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365086#issuecomment-3378453066
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amnore, I stumbled on the same error (`Execution failed for task ':nixDownloadDeps'`) in another Android project, and worked around it by replacing `gradle nixDownloadDeps` with `gradle help --write-verification-metadata sha256`, ie:
```
gradleUpdateScript = ''
  runHook preBuild
  gradle help --write-verification-metadata sha256
'';
```
See https://github.com/NixOS/nixpkgs/pull/383115 for more explanations.
