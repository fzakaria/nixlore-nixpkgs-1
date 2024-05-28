From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch: allow lazy loading libnvrtc
Date: Tue, 28 May 2024 21:23:16 +0000
Message-ID: <297590.c2136134709@nixpkgs.nixlore.dev>
In-Reply-To: <297590@nixpkgs.nixlore.dev>
References: <297590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297590#issuecomment-2136134709
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge Thanks for the clarification!

> Pretty much, the PR stalled after the hooks were moved from cudaPackages to the top-level. 

Is this related to the following warnings that I saw recently?

```console
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
trace: warning: cudaPackages.autoAddDriverRunpath is deprecated, use pkgs.autoAddDriverRunpath instead
trace: warning: cudaPackages.autoFixElfFiles is deprecated, use pkgs.autoFixElfFiles instead
trace: warning: cudaPackages.autoAddOpenGLRunpathHook is deprecated, use pkgs.autoAddDriverRunpath instead
```

> the fix to the pytorch problem specifically amounts to adding "${lib.getLib cudaPackages.cuda_nvrtc}/lib" to the RUNPATHs

I saw your fix mentioned in another thread which seems like a good temporary solution. Is it not acceptable to patch it like that at this moment?

> I'm also getting more skeptical about the bash approach

I also find that bash scripts are not the easiest to read and to maintain ... but it is probably my problem :(
