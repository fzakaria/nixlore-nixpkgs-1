From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kondo: install shell completion
Date: Mon, 22 Jul 2024 11:20:09 +0000
Message-ID: <328729.c2242715893@nixpkgs.nixlore.dev>
In-Reply-To: <328729@nixpkgs.nixlore.dev>
References: <328729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328729#issuecomment-2242715893
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you guard the generation of the completions for cross-compilation, e.g. `lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)`?

Also, the most common practice is to generate and install shell completions in one step, without temp files, see for example https://github.com/NixOS/nixpkgs/pull/327130 .
