From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Color channels swapped in OpenGL applications after upgrade to NixOS 24.11
Date: Mon, 30 Dec 2024 14:59:05 +0000
Message-ID: <368424.c2565589618@nixpkgs.nixlore.dev>
In-Reply-To: <368424@nixpkgs.nixlore.dev>
References: <368424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368424#issuecomment-2565589618
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `MESA: error: ZINK: failed to choose pdev glx: failed to create drisw screen GLX_MESA_copy_sub_buffer, GLX_MESA_gl_interop, GLX_MESA_query_renderer, GLX_MESA_query_renderer, GLX_SGIS_multisample, GLX_SGIX_fbconfig, Extended renderer info (GLX_MESA_query_renderer): OpenGL renderer string: llvmpipe (LLVM 17.0.6, 256 bits)`

This reads to me like you weren't using hardware acceleration at all previously?

Until that's fixed properly, you could probably revert to that state by forcing OpenGL rendering back to software rendering (llvmpipe).
