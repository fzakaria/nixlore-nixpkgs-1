From: "Stroopwafe1" <Stroopwafe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build flutter app with flutter 3.19 new Gradle structure
Date: Sat, 22 Mar 2025 19:07:32 +0000
Message-ID: <289936.c2745414102@nixpkgs.nixlore.dev>
In-Reply-To: <289936@nixpkgs.nixlore.dev>
References: <289936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289936#issuecomment-2745414102
X-GitHub-Login: Stroopwafe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I make the gradle project in the nix store `[...]flutter-wrapped-3.27.1-sdk-links/packages/flutter_tools/gradle` writeable for the user (just as a test), I get the following error:
> 
> ```
> Build not found: BuildId(buildRoot=/var/home/mouwrice/.cache/flutter/nix-flutter-tools-gradle/cb4b5fff73) 
> available builds {BuildId(buildRoot=/var/home/mouwrice/Documents/plan-a/app-child/android)=:, BuildId(buildRoot=/nix/store/nir2w2fd8xj3i45gmqbbqbcm4kivf1j4-flutter-wrapped-3.27.1-sdk-links/packages/flutter_tools/gradle)=:gradle}
> ```
> 
> So there must still be something going wrong with the nix-flutter-tools-gradle thingy?

This also happens if you change the gradle project cache dir to a writable location like 
```bash
export _JAVA_OPTIONS="-Dorg.gradle.projectcachedir=$XDG_CACHE_HOME/gradle"
```

I am pretty new to Nix, and understand the philosophy of declarative configurations and immutability. But I would like some explanation of how we can declaratively make packages like Flutter work
