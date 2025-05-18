From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: 5.5.0 -> 5.6.0
Date: Sun, 18 May 2025 21:49:06 +0000
Message-ID: <408451.c2889229601@nixpkgs.nixlore.dev>
In-Reply-To: <408451@nixpkgs.nixlore.dev>
References: <408451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408451#issuecomment-2889229601
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: there seems to be some global state lingering around, initially Archi instantly closed after starting it, with errors regarding:
```
!MESSAGE FrameworkEvent ERROR
!STACK 0
org.osgi.framework.BundleException: Could not resolve module: org.eclipse.ecf [96]
  Unresolved requirement: Import-Package: org.eclipse.core.runtime.jobs
```

This was fixed by (re)moving the `$HOME/.archi` directory - sadly I cannot reproduce this issue anymore.
