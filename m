From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcsh: 6.24.14 -> 6.24.15
Date: Fri, 18 Apr 2025 23:00:26 +0000
Message-ID: <379403.c2816324862@nixpkgs.nixlore.dev>
In-Reply-To: <379403@nixpkgs.nixlore.dev>
References: <379403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379403#issuecomment-2816324862
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379403`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- radiance

  :white_check_mark: 5 packages built:

- magic-vlsi
- nwchem
- orangefs
- tcsh
- tptp

radiance (also failing on master) failure log:
```
/build/source/src/common/rglsurf.c: In function 'newtess':
/build/source/src/common/rglsurf.c:115:48: error: passing argument 3 of 'gluTessCallback' from incompatible pointer type [-Wincompatible-pointer-types]
  115 |         gluTessCallback(gluto, GLU_TESS_BEGIN, glBegin);
      |                                                ^~~~~~~
      |                                                |
      |                                                void (*)(GLenum) {aka void (*)(unsigned int)}
In file included from /build/source/src/common/radogl.h:15,
                 from /build/source/src/common/rglsurf.c:10:
/nix/store/clrl18rc0rnrij3crwrzks9agk9pbgmi-glu-9.0.3-dev/include/GL/glu.h:336:87: note: expected '_GLUfuncptr' {aka 'void (*)(void)'} but argument is of type 'void (*)(GLenum)' {aka 'void (*)(unsigned int)'}
  336 | GLAPI void GLAPIENTRY gluTessCallback (GLUtesselator* tess, GLenum which, _GLUfuncptr CallBackFunc);
      |                                                                           ~~~~~~~~~~~~^~~~~~~~~~~~
/build/source/src/common/rglsurf.c:116:49: error: passing argument 3 of 'gluTessCallback' from incompatible pointer type [-Wincompatible-pointer-types]
  116 |         gluTessCallback(gluto, GLU_TESS_VERTEX, glVertex3dv);
      |                                                 ^~~~~~~~~~~
      |                                                 |
      |                                                 void (*)(const GLdouble *) {aka void (*)(const double *)}
/nix/store/clrl18rc0rnrij3crwrzks9agk9pbgmi-glu-9.0.3-dev/include/GL/glu.h:336:87: note: expected '_GLUfuncptr' {aka 'void (*)(void)'} but argument is of type 'void (*)(const GLdouble *)' {aka 'void (*)(const double *)'}
  336 | GLAPI void GLAPIENTRY gluTessCallback (GLUtesselator* tess, GLenum which, _GLUfuncptr CallBackFunc);
      |                                                                           ~~~~~~~~~~~~^~~~~~~~~~~~
make[2]: *** [src/common/CMakeFiles/rgl.dir/build.make:149: src/common/CMakeFiles/rgl.dir/rglsurf.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
```
