From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gupnp-igd:_1.2.0_=E2=86=92_1.6.0;_gupnp-igd:_re?= =?utf-8?q?factor;_libnice:_refactor_and_switch_to_gupnp-igd=5F1=5F6?=
Date: Fri, 11 Apr 2025 19:55:54 +0000
Message-ID: <395063.c2797901214@nixpkgs.nixlore.dev>
In-Reply-To: <395063@nixpkgs.nixlore.dev>
References: <395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395063#issuecomment-2797901214
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it will likely crash at runtime as symbols from `libsoup_2` will clash with the ones from `libsoup_3`.
> 
> like dino:
> 
> ```
> (process:24820): libsoup-ERROR **: 21:32:11.757: libsoup2 symbols detected. Using libsoup2 and libsoup3 in the same process is not supported.
> ```
> 
> Is there a workaround until this PR is merged? gupnp propagated libsoup_2_4 which is not ideal.

that is what i have been saying. There were countless collisions between libsoup_2_4 and libsoup_3 *before* this PR, this PR does break some other stuff the same way but also fixes some. And moves in the right direction. @jtojnar was blocking this as breaking because it introduces new libsoup collisions on wxwidgets based packages. With a breakage caused from gupnp that argument goes away: it stands to reason this PR would fix some things, even if it breaks others.
