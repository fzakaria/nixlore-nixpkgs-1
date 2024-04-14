From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.pbdSLAP: trying to fix build
Date: Sun, 14 Apr 2024 13:25:02 +0000
Message-ID: <300026.c2054061283@nixpkgs.nixlore.dev>
In-Reply-To: <300026@nixpkgs.nixlore.dev>
References: <300026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300026#issuecomment-2054061283
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here is that it initializes MPI in `zzz.r` on load, so it fails the load check (which you can't disable). This is difficult to work around without extensive patching.
