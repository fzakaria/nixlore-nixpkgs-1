From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdevil: fix compilation on Darwin with clang
Date: Mon, 06 May 2024 17:50:30 +0000
Message-ID: <309606.c2096594413@nixpkgs.nixlore.dev>
In-Reply-To: <309606@nixpkgs.nixlore.dev>
References: <309606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309606#issuecomment-2096594413
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, when building with nix-review, there's a further error:
```
./../src-ILUT/src/ilut_opengl.c:147:18: error: incompatible function pointer types assigning to 'ILGLTEXIMAGE3DARBPROC' (aka 'void (*)(unsigned int, int, unsigned int, int, int, int, int, unsigned int, unsig
ned int, const void *)') from 'void (GLenum, GLint, GLint, GLsizei, GLsizei, GLsizei, GLint, GLenum, GLenum, const GLvoid *)' (aka 'void (unsigned int, int, int, int, int, int, int, unsigned int, unsigned in
t, const void *)') [-Wincompatible-function-pointer-types]
                ilGLTexImage3D = glTexImage3D;
                               ^ ~~~~~~~~~~~~
```
and adding `-Wno-incompatible-function-pointer-types` didn't seem to fix things. :-/
