From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {febio, febio-studio}: darwin sdk refactor; fix qt 6.8 build
Date: Fri, 01 Nov 2024 18:45:01 +0000
Message-ID: <352943.c2452406591@nixpkgs.nixlore.dev>
In-Reply-To: <352943@nixpkgs.nixlore.dev>
References: <352943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352943#issuecomment-2452406591
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That’s backwards: the 10.12 SDK cannot compile code with availability checks for 10.13+ APIs, because it doesn’t have the 10.13+ APIs. Availability checks are a runtime thing: you need an SDK that is at least the maximum of all availability checks. Rarely, things will use the preprocessor `MAC_OS_X_VERSION_MAX_ALLOWED` definition to gate their availability checks, but in that case you’re still missing out on functionality for no gain in compatibility by using an old SDK.
