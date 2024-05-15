From: "ryanrasti" <ryanrasti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog-agent: panic: must be called from a bundle
Date: Wed, 15 May 2024 01:37:36 +0000
Message-ID: <299469.c2111424998@nixpkgs.nixlore.dev>
In-Reply-To: <299469@nixpkgs.nixlore.dev>
References: <299469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299469#issuecomment-2111424998
X-GitHub-Login: ryanrasti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue too. It's almost certainly [this issue](https://github.com/DataDog/datadog-agent/blob/95f4d66f5fb0c10940e0f9b8fc2ab33f0c6099f0/pkg/util/fxutil/createcomponent.go#L80) coupled with the fact that the default go builder is the unsupported version.

I was able to workaround by downgrading versions via:

`pkgs.datadog-agent.override { buildGoModule = pkgs.buildGo121Module; }`
