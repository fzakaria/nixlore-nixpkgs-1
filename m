From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpsl: make python both a build and runtime dependency
Date: Fri, 16 Aug 2024 02:33:00 +0000
Message-ID: <321150.c2292622560@nixpkgs.nixlore.dev>
In-Reply-To: <321150@nixpkgs.nixlore.dev>
References: <321150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321150#issuecomment-2292622560
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also broke `pkgsStatic.curl`. I assume that's used somewhere, given it [is actively maintained](https://github.com/NixOS/nixpkgs/pull/287515)?

[Edit:] My apologies, this isn't quite right. This did add the dependency from pkgsStatic.libpsl to pkgsStatic.python3, but at the time of merging this, pkgsStatic.python3 was still building fine. So this isn't the root cause. [Edit2:] Updating to Python 3.12 was what [broke](https://github.com/NixOS/nixpkgs/issues/325302) `pkgsStatic.python3`. The temporary [fix](https://github.com/NixOS/nixpkgs/pull/335458) is to avoid this dependency.
