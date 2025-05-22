From: "VAWVAW" <VAWVAW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-discord: init mautrix-discord module
Date: Thu, 22 May 2025 18:40:49 +0000
Message-ID: <404871.c2902219476@nixpkgs.nixlore.dev>
In-Reply-To: <404871@nixpkgs.nixlore.dev>
References: <404871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404871#issuecomment-2902219476
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has a problematic interaction when using `matrix-synapse` with workers and impermanence.

This systemd service will be started after synapse. Synapse and the workers will fail because the registration file does not exist. After that the bridge will be started anyway and create the registration file. Synapse finds it on it's first retry and also starts. But the workers will just be marked as inactive and not restarted.

This problem also exists in other bridges.
#355025 fixes this by making a new unit that can run before synapse is started.

Could you add the same service to this PR?
