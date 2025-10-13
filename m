From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Pangolin stack
Date: Mon, 13 Oct 2025 09:11:14 +0000
Message-ID: <400124.c3396558863@nixpkgs.nixlore.dev>
In-Reply-To: <400124@nixpkgs.nixlore.dev>
References: <400124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400124#issuecomment-3396558863
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In your `secrets.yaml`, you need the SERVER_SECRET environment variable set, like I posted above.

Looking at your encrypted secrets files, it looks like you passed a Pangolin configuration to SOPS, which is not correct. All you need is a YAML key named `pangolin` set to a string like so:
```yaml
pangolin: "SERVER_SECRET=2w34etdr546rftygu8678yuhihg87objpvfctoyvihdr4u6"
```
Naturally, don't use this secret.
