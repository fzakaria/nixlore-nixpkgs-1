From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitkraken: 9.9.2 -> 9.10.0
Date: Thu, 07 Dec 2023 00:27:27 +0000
Message-ID: <272139.c1843934846@nixpkgs.nixlore.dev>
In-Reply-To: <272139@nixpkgs.nixlore.dev>
References: <272139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272139#issuecomment-1843934846
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it should be possible to patch gitkranen so that it always uses git from nixpkgs
> 
> That would be so great. I’m not at all an expert in nix software packaging, but I did try to mess with the `installPhase` to link the `git` binary from nixpkgs to the bundled `git` binary of Gitkraken (located under `share/resources/app.asar.unpacked/git/bin/git`) without success, I always get a `Permission denied` error. The files belong to `root`, and it seems that the user is `nixbld` in this phase.
> 
> Not sure how to do that. Did you have something particular in mind?

add this postFixup

```
@@ -131,6 +177,8 @@ let
         patchelf --set-rpath ${libPath}:$out/share/${pname} $file || true
       done
       popd
+      rm -rf $out/share/gitkraken/resources/app.asar.unpacked/git
+      ln -s -f ${git} $out/share/gitkraken/resources/app.asar.unpacked/git
     '';
```
