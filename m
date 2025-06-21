From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Sat, 21 Jun 2025 07:20:12 +0000
Message-ID: <418499.c2993397248@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#issuecomment-2993397248
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can pin raysession to python312Packages instead.

A clarification: `cgitb` was a standard python module but it got deprecated and removed in python 3.13 (hence the failure).

Upstream is aware of this and has been fixed in [master](https://github.com/Houston4444/HoustonPatchbay/blob/main/source/patchbay/patchcanvas/portgroup_widget.py) 
but the [latest release (14.4)](https://github.com/Houston4444/HoustonPatchbay/blob/0716077f4713b0c627d42a537ed729d9e282a181/patchbay/patchcanvas/portgroup_widget.py) doesn't contain the fix so to fix raysession we could package the fork *and* pin raysession to python312 until a new release is made. That is if there is still demand for raysession
