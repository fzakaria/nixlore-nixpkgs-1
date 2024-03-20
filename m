From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: Add needed rocm libraries to rocmPath
Date: Wed, 20 Mar 2024 15:37:14 +0000
Message-ID: <297447.c2009869027@nixpkgs.nixlore.dev>
In-Reply-To: <297447@nixpkgs.nixlore.dev>
References: <297447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297447#issuecomment-2009869027
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does this fix? 0.1.29 superficially seems to be working fine already?

It's currently broken on master when building with `rocm` which you can test running this command:
` nix-build --expr '(import ./. {}).ollama.override { acceleration = "rocm"; }'`
