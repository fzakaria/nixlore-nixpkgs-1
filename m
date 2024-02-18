From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: vaultwarden: add DATA_FOLDER config variable
Date: Sun, 18 Feb 2024 17:56:07 +0000
Message-ID: <289473.c1951398818@nixpkgs.nixlore.dev>
In-Reply-To: <289473@nixpkgs.nixlore.dev>
References: <289473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289473#issuecomment-1951398818
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I've [opened a PR](https://github.com/NixOS/nixpkgs/pull/278811) for this a while ago, but unfortunately haven't gotten around do coming back to it yet.

But afaik, all that's missing to make the backup service work as well is setting `DATA_FOLDER` there as an environment variable, which you can do manually e.g. via `systemd.services.backup-vaultwarden.environment.DATA_FOLDER = lib.mkForce "<your value>"`.

(there's some more intricacies to adding a "nice" automatic option for this, e.g. who creates that directory, how to make sure of it has fitting access rights, etc., which is why that PR isn't done yet)
