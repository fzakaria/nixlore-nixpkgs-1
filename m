From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.12.7_=E2=86=92_2.13.2?=
Date: Thu, 18 Jul 2024 15:22:11 +0000
Message-ID: <326637.c2236850730@nixpkgs.nixlore.dev>
In-Reply-To: <326637@nixpkgs.nixlore.dev>
References: <326637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326637#issuecomment-2236850730
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@trofi that sounds like an issue with the build system. Looking at the code, the path refers to `build/copying` since Meson does out-of-tree builds:

https://github.com/hughsie/colord/blob/4a5a8ac167f940d74b4ac6e3f588bd50b8b777ea/doc/api/colord-docs.xml#L107

The following appears to fix it:

```
substituteInPlace doc/api/colord-docs.xml --replace-fail "../../COPYING" "../../../COPYING"
```

But that is not upstreamable since build directory location is configurable.

Also for some reason, the warning actually shows correct relative path (one higher than used).

And it is not clear to me why it fails when there is a xinclude fallback.
