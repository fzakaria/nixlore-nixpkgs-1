From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: fix darwin build
Date: Fri, 16 Aug 2024 05:48:30 +0000
Message-ID: <324666.c2292856978@nixpkgs.nixlore.dev>
In-Reply-To: <324666@nixpkgs.nixlore.dev>
References: <324666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324666#issuecomment-2292856978
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @eliandoran I force-pushed your branch to solve merge conflicts.

The build was working but launching `calibre` was failing because of PyQt6 was missing.

So I just put back `pyqt6` to `buildInputs`. And I don't really understand why, but it still needs to be on `propagatedBuildInput`. I am trying with putting it in `nativeBuildInput` instead, and it works.

I can launch `calibre`.

`ebook-viewer` still doesn't work since it needs QtWebEngine.
