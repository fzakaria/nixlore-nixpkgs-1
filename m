From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyobjc-core: init at 10.3.1
Date: Fri, 22 Nov 2024 17:46:31 +0000
Message-ID: <358063.c2494413060@nixpkgs.nixlore.dev>
In-Reply-To: <358063@nixpkgs.nixlore.dev>
References: <358063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358063#issuecomment-2494413060
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>        >   File "/nix/store/4x0n3j7gh0di0h9mr5a93r1q3z2nzq44-python3.12-pyobjc-core-10.3.1/lib/python3.12/site-packages/PyObjCTools/TestSupport.py", line 1414, in run
>        >     cls.sharedApplication()
>        > ValueError: NSInvalidArgumentException - -[__NSCFType pointSize]: unrecognized selector sent to instance 0x6000030886c0
>        For full logs, run 'nix log /nix/store/jly4z1v62y7sa210g29nlr5nqmm7m0gs-python3.12-pyobjc-core-10.3.1.drv'.
> ```

~~@domenkozar Please look at the log and tell me which test was being run when it failed. The last 25 log lines don't tell me enough.~~

@domankozar tell me more about the system that's building this. Is it on Rosetta? x86? Which SDK is in use? (This is building on SDK 11.3 on aarch64). When I run unittest, it doesn't show these two lines:
> 2024-11-22 11:01:04.320 python3.12[68975:231545759] XType: [com.apple](http://com.apple/).fonts is not accessible.
> 2024-11-22 11:01:04.320 python3.12[68975:231545759] XType: XTFontStaticRegistry is enabled.
