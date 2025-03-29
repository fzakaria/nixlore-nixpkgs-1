From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: androidsdk arm64-v8a-29_r13 due to incorrect hash
Date: Sat, 29 Mar 2025 01:48:40 +0000
Message-ID: <391715.c2763004371@nixpkgs.nixlore.dev>
In-Reply-To: <391715@nixpkgs.nixlore.dev>
References: <391715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391715#issuecomment-2763004371
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this too.  If you don't actually need the full android environment you can strip out android 29 by something like this:

``` 
        let 
          android = androidenv.composeAndroidPackages {
            platformVersions = [ "34" ];
            buildToolsVersions = [ "34.0.0" ];
            abiVersions = [ "arm64-v8a" ];
          };
        in android.androidsdk
```

I'm still trying to figure out what's needed to build my project, so this is a work in progress.
