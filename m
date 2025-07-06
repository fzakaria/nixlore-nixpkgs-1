From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea-actions-runner: registers hundreds of runners because of permission denied
Date: Sun, 06 Jul 2025 18:41:16 +0000
Message-ID: <422967.c3042332766@nixpkgs.nixlore.dev>
In-Reply-To: <422967@nixpkgs.nixlore.dev>
References: <422967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422967#issuecomment-3042332766
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not doing that as dynamic user 
`systemd.services.gitea-runner-default.serviceConfig.DynamicUser = lib.mkForce false;`
seems to fix the issue
(otherwise fixing the permissions would fix that)
