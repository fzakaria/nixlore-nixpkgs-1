From: "exploitoverload" <exploitoverload@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] objection: init at 1.11.0-unstable-2024-09-13
Date: Tue, 26 Nov 2024 11:32:49 +0000
Message-ID: <347930.c2500415698@nixpkgs.nixlore.dev>
In-Reply-To: <347930@nixpkgs.nixlore.dev>
References: <347930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347930#issuecomment-2500415698
X-GitHub-Login: exploitoverload
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst I have made some changes, I have included the build-tools path in the package as it was necessary to include zipalign. I have tested it and there should be no more problems when signing or patching apks. I have a doubt if it is the best option to specify directly the version of the android build-tools in the package itself or if there is another better option. Another thing to mention, is that now when using android build-tools it is necessary to accept the license either through nixpkgs configuration or through environment variables:

```
       You must accept the following licenses:
         - android-sdk-license

       a)
         by setting nixpkgs config option 'android_sdk.accept_license = true;'.
       b)
         by an environment variable for a single invocation of the nix tools.
           $ export NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1
```
