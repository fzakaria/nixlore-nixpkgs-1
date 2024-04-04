From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "xonsh: set dontWrapPythonPrograms"
Date: Thu, 04 Apr 2024 11:35:36 +0000
Message-ID: <301449.c2036927976@nixpkgs.nixlore.dev>
In-Reply-To: <301449@nixpkgs.nixlore.dev>
References: <301449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301449#issuecomment-2036927976
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running into this myself. Sadly the unwrapped xonsh isn't available by itself so overriding `dontWrapPythonPrograms = false` in an overlay is bothersome. Ideally xonsh-unwrapped would be available as a package itself....

The reason xonsh is wrapped in the first place is https://github.com/NixOS/nixpkgs/pull/240246, providing a way to add extra python packages that can be imported. The base package was pretty much kept without major changes that would allow it to not be wrapped at all.
