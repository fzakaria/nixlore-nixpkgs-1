From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] museum: init at 0-unstable-2024-03-02
Date: Thu, 23 May 2024 15:36:26 +0000
Message-ID: <292813.c2127442212@nixpkgs.nixlore.dev>
In-Reply-To: <292813@nixpkgs.nixlore.dev>
References: <292813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292813#issuecomment-2127442212
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've took back what you've did with a more recent version and tried it. 
For me it fails completely because it's searching for a configurations/local.yaml. 
I tried to dig up a bit and found out that it's searching for this file here : https://github.com/ente-io/ente/blob/photos-v0.8.94/server/pkg/utils/config/config.go#L44. 
I'm not an expert in development but for me it does not look that good to have it like that. 
I'm not sure it can work within Nix right ? 
I tried to do a symlink from the share/configurations to bin/configurations to have it alongside the binary but even there it has to be run from the same folder. 
I'm not sure you can fix it with Nix but maybe I'm wrong.
