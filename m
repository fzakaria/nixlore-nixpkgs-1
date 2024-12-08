From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.elevenlabs: fix meta.changelog
Date: Sun, 08 Dec 2024 19:12:07 +0000
Message-ID: <362692.c2526338226@nixpkgs.nixlore.dev>
In-Reply-To: <362692@nixpkgs.nixlore.dev>
References: <362692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362692#issuecomment-2526338226
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wanted to expose this as part of the package's API via overrideAttrs, you'd have to make it a mkDerivation argument. I'd question the need to do that though.

Additionally, I personally find overrideAttrs to be the wrong place for external APIs as it's a tool for changing derivation-internal details, not abstract package-specific options.
While not ideal, the regular packag inputs function args (`override`) are more appropriate IMHO. I use those in our ffmpeg package to allow fetching any version of ffmpeg and it's that same interface that is used to construct our 3 ffmpeg versions that we support. All without needing to use finalAttrs or overrideAttrs.
