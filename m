From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: clean up wrapper, add options and format
Date: Thu, 20 Jun 2024 09:01:51 +0000
Message-ID: <321076.c2180178982@nixpkgs.nixlore.dev>
In-Reply-To: <321076@nixpkgs.nixlore.dev>
References: <321076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321076#issuecomment-2180178982
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linsui Well, the main benefit is making sure those packages are installed/deleted with the program and that it functions as it should out of the box.

For example, say that I want to try yazi but `unar` has not been added to the wrapper. This means I also need to install `unar` in order to preview archive files. As such, I need to remember to remove `unar` when I no longer want to use yazi, else I'd have a package I don't need in my PATH, which also won't be cleaned up by the GC.

Therefore, by adding the tools we need to the wrapper, we're effectively coupling them to the main program.
