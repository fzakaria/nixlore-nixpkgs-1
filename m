From: "liarokapisv" <liarokapisv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jlink software tools: init at V7.92k
Date: Thu, 26 Oct 2023 01:46:56 +0000
Message-ID: <263487.c1780288393@nixpkgs.nixlore.dev>
In-Reply-To: <263487@nixpkgs.nixlore.dev>
References: <263487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263487#issuecomment-1780288393
X-GitHub-Login: liarokapisv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on Standalone and on NixOS, making sure that the applications run properly with the debug probes.
If one wants to actually test a JLink on NixOS, they will have to add the package to `programs.udev.packages` for the device to be recognized.

I am aware that the conditional `fetchurl` instead of `requireFile` may be a bit controversial.
I believe that it is a bit more ergonomic for users that are aware of the package's license and
want to automate its installation.

If not deemed acceptable, could we perhaps add the `sha256` and `url` attributes to the `src`'s `passthru` ? I think this requires overriding `requireFile`, but I may be wrong. Users could then override the `src` attribute by explicitly using `fetchurl` and reusing the `passthru` attributes.
