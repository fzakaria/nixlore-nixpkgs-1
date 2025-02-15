From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkSettingsOption or mkConfigFileOption
Date: Sat, 15 Feb 2025 14:22:50 +0000
Message-ID: <379148.c2660945847@nixpkgs.nixlore.dev>
In-Reply-To: <379148@nixpkgs.nixlore.dev>
References: <379148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379148#issuecomment-2660945847
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While implementing this, I ran into an issue. I'm using `pkgs.formats.*.generate` for the `apply` function; however, a bunch of modules symlink the configuration files using `.text` instead of `.source`. This is for good reason: multiple options appending to the same configuration file. This use case will not be solved unless we have a way of outputting the generated text instead of whatever `.source` consumes.

Does anyone know of a way to get this? Jotting down a few options of which I do not know the viability:
- Get text somehow from the output of `pkgs.formats.*.generate`
- Write a new method/attr in `pkgs.formats.*` to get the text (bad idea probably since this would change the function signature -- though it's only an addition and no removal)
