From: "RichardJActon" <RichardJActon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio: fails to launch
Date: Sun, 07 Dec 2025 18:19:56 +0000
Message-ID: <422962.c3622789488@nixpkgs.nixlore.dev>
In-Reply-To: <422962@nixpkgs.nixlore.dev>
References: <422962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422962#issuecomment-3622789488
X-GitHub-Login: RichardJActon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've go the same issue

```
[29698:1207/181325.506146:ERROR:ui/gl/init/gl_factory.cc:103] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default)].
[29698:1207/181325.508338:ERROR:components/viz/service/main/viz_main_impl.cc:184] Exiting GPU process due to errors during initialization
/bin/sh: line 1: /usr/bin/which: No such file or directory
segmentation fault (core dumped)  rstudio
```

As the error seems GPU related I'm using an AMD 7840U's onboard graphics.

I tried building the rstudio package from master and running the resulting binary and that seems to work so I think it may originate in the wrapper not the core package.

update:
If I build the package locally and run the resulting binary it seems to work find whilst producing pretty much the same errors so the segfault may be unrelated to any of these logs.

```
nix-build -A rstudio
nix/store/d108qn5ybxgy02x2927bw4ljyhhhbrjj-RStudio-2025.05.1+513/bin/rstudio 
```

```
[170391:1207/224258.879942:ERROR:ui/gl/init/gl_factory.cc:103] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default)].
[170391:1207/224258.885722:ERROR:components/viz/service/main/viz_main_impl.cc:183] Exiting GPU process due to errors during initialization
/bin/sh: line 1: /usr/bin/which: No such file or directory
[170444:1207/224259.951012:ERROR:ui/gl/init/gl_factory.cc:103] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default)].
[170444:1207/224259.953619:ERROR:components/viz/service/main/viz_main_impl.cc:183] Exiting GPU process due to errors during initialization
[170457:1207/224259.985352:ERROR:ui/gl/init/gl_factory.cc:103] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default)].
[170457:1207/224259.987152:ERROR:components/viz/service/main/viz_main_impl.cc:183] Exiting GPU process due to errors during initialization
[170468:1207/224300.014171:ERROR:ui/gl/init/gl_factory.cc:103] Requested GL implementation (gl=none,angle=none) not found in allowed implementations: [(gl=egl-angle,angle=default)].
[170468:1207/224300.016536:ERROR:components/viz/service/main/viz_main_impl.cc:183] Exiting GPU process due to errors during initialization
```
