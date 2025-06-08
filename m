From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sun, 08 Jun 2025 10:20:13 +0000
Message-ID: <412668.r2908304398@nixpkgs.nixlore.dev>
In-Reply-To: <412668@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#pullrequestreview-2908304398
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a good start, but still needs some more work to get ready. We should check the for presence of credentials whose absence results in LibreChat crashing without any useful information (so the user knows what's going on). As mentioned I also need to refactor the log and storage paths in the package to use environment variables instead (and then open a PR on upstream, as this is generally a good idea to have regardless of NixOS).

I have uploaded my own config here, feel free to take what you need from it: https://gist.github.com/niklaskorz/01f3b57920555ccb6a4c39a6bebedc0c (the environment file sets `MONGO_URI`, `CREDS_KEY`, `CREDS_IV`, `MEILI_MASTER_KEY`, `JWT_SECRET`, `JWT_REFRESH_SECRET`, `OPENID_CLIENT_SECRET`, `OPENID_SESSION_SECRET`, `AZURE_API_KEY` and a few other vars)
