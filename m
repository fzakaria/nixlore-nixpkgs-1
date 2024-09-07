From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] osu-lazer{,-bin}: 2024.817.0 -> 2024.906.1
Date: Sat, 07 Sep 2024 19:16:08 +0000
Message-ID: <340125.c2336410833@nixpkgs.nixlore.dev>
In-Reply-To: <340125@nixpkgs.nixlore.dev>
References: <340125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340125#issuecomment-2336410833
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need to set the environment variable for Darwin systems as well?

I did some digging and this is what I have (not tested):

```
patchPhase = ''
  runHook prePatch
  ${xcbuild}/bin/plutil -replace LSEnvironment -json '{"OSU_EXTERNAL_UPDATE_PROVIDER":"1"}' 'osu!.app/Contents/Info.plist'
  runHook postPatch
'';
```

Ref: https://superuser.com/questions/476752/setting-environment-variables-in-os-x-for-gui-applications

Update:

The patch can be applied to Info.plist no problem but osu can't launch after the modification with the following error:

```
The application cannot be opened for an unexpected reason, error=Error Domain=RBSRequestErrorDomain Code=5 "Launch failed." UserInfo={NSLocalizedFailureReason=Launch failed., NSUnderlyingError=0x600001dee040 {Error Domain=NSPOSIXErrorDomain Code=153 "Unknown error: 153" UserInfo={NSLocalizedDescription=Launchd job spawn failed}}}
```

I don't know how to approach this
