From: "ealap" <ealap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Mon, 05 May 2025 18:37:55 +0000
Message-ID: <404324.c2851977270@nixpkgs.nixlore.dev>
In-Reply-To: <404324@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#issuecomment-2851977270
X-GitHub-Login: ealap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I saw [someone upstream](https://github.com/apple/pkl/issues/113#issuecomment-2692313632) package it so that the `temurin` requirement is not needed anymore, should we implement that in a seperate PR?
> 
> > ```
> > substituteInPlace buildSrc/build.gradle.kts \ 
> > --replace-fail "vendor = JvmVendorSpec.ADOPTIUM" "" 
> > substituteInPlace buildSrc/src/main/kotlin/pklJavaLibrary.gradle.kts \
> > --replace-fail "vendor = info.jdkVendor" "" 
> > substituteInPlace buildSrc/src/main/kotlin/BuildInfo.kt \
> > --replace-fail "vendor.set(jdkVendor)" ""
> > ```

I can confirm that this works! Could I include here on a separate commit or is it much preferred here to create separate PR?
