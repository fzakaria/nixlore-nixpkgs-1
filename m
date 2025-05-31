From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {,nixos/}pocket-id: 0.53.0 -> 1.1.0
Date: Sat, 31 May 2025 10:20:57 +0000
Message-ID: <411229.c2924876099@nixpkgs.nixlore.dev>
In-Reply-To: <411229@nixpkgs.nixlore.dev>
References: <411229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411229#issuecomment-2924876099
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We noticed an issue with the image loading like the logo and background falling back to their alt text due to 404 responses For now I'm rolling back from 1.1.0 to 1.0.0 and will figure out the reason when I'm less busy

Upstream bug report: https://github.com/pocket-id/pocket-id/issues/597

It's also present on 1.0.0, so the 1.1.0 update didn't cause it. After all I don't think it's a blocker


> I got this working as a first time user of pocket-id, however I was unable to add passkeys when accessing the app through http://localhost:1411/login/setup as documented at the bottom of the [pocket-id installation instructions](https://pocket-id.org/docs/setup/installation). I was able to add passkeys after setting up a reverse proxy with https and setting APP_URL and TRUST_PROXY

@jmoggr It may be intentional by the Pocket ID software to make it more secure by only allowing it with HTTPS. I don't think it's a bug with the nix package or module, but we haven't looked into it deeply. I think It's worth reporting it at https://github.com/pocket-id/pocket-id/issues
