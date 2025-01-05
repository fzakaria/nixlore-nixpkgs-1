From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: disable PIE hardening
Date: Sun, 05 Jan 2025 19:53:03 +0000
Message-ID: <371118.c2571733692@nixpkgs.nixlore.dev>
In-Reply-To: <371118@nixpkgs.nixlore.dev>
References: <371118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371118#issuecomment-2571733692
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh I think I understand: clisp-link uses bash? I'm very unfamiliar with cross compiling but since clisp-link runs on postInstall wouldn't that mean we need it in nativeBuildInputs, not buildInputs?

clisp-link is a bash script, yes. Since the script is put in $out/bin to be executed on the host platform, it needs bash from buildInputs.
But it is also executed at build time, which I overlooked. In that case it would be easiest to just do `bash ./clisp-link` in postInstall.
(Cross build is broken anyway due to a broken dependency.)
