From: "Yumekui" <Yumekui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: asymptote on Darwin
Date: Mon, 13 Jan 2025 03:57:13 +0000
Message-ID: <373106.c2586130226@nixpkgs.nixlore.dev>
In-Reply-To: <373106@nixpkgs.nixlore.dev>
References: <373106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373106#issuecomment-2586130226
X-GitHub-Login: Yumekui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the Makefile on darwin does not contain `-lGLX` at all. The relevant section that generates that part of the Makefile seems to be here: https://github.com/vectorgraphics/asymptote/blob/2.95/configure.ac#L712-L738. Building asymptote-2.95 with the `postConfigure` phase commented out still fails, but now during the buildPhase. However, texlive.pkgs.asymptote (asymptote-2.92) builds successfully.
