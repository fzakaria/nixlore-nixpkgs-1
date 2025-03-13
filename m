From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: init at 0.10.9-unstable-2025-03-11
Date: Thu, 13 Mar 2025 19:02:47 +0000
Message-ID: <389363.c2722412326@nixpkgs.nixlore.dev>
In-Reply-To: <389363@nixpkgs.nixlore.dev>
References: <389363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389363#issuecomment-2722412326
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, managed to figure it out...

Java is weird in the sense that it `user.home` system property is the actual user home and to the `$HOME` envvar.

I tried many ways, but I couldn't override `user.home` for some reason, passing in java flags.
In the end, I realized that `local-repo` is not only the place where `clojure`/`clj` looks for files (like used in the main derivation), but also where it caches it.

The fix was pretty easy afterwards.
