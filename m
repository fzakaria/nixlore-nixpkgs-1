From: "mhutter" <mhutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `virtualisation.containers` uses outdated configuration format
Date: Thu, 11 Jan 2024 14:48:56 +0000
Message-ID: <280288.c1887343246@nixpkgs.nixlore.dev>
In-Reply-To: <280288@nixpkgs.nixlore.dev>
References: <280288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280288#issuecomment-1887343246
X-GitHub-Login: mhutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be willing to provide a PR that fixes/improves this.

I see 2 possible solution approaches:

1. Implement `registriesConf.settings`, convert the existing options into the structure needed, and merge everything together
2. Implement `registries.<prefix>.*` with options that map to configuration parameters available (`insecure`, `blocked`, `location`, ...)
