From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails for multiple packages
Date: Mon, 27 Nov 2023 20:11:01 +0000
Message-ID: <270374.c1828512257@nixpkgs.nixlore.dev>
In-Reply-To: <270374@nixpkgs.nixlore.dev>
References: <270374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270374#issuecomment-1828512257
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant lines from the log are
```
error: builder for '/nix/store/rqwlnffcswwhf5hj9cplb15gg8xw9ghj-nvidia-vaapi-driver-0.0.11.drv' failed with exit code 1
error: builder for '/nix/store/fm78jkqszrbcxdscx1c1jgm1z8g7hj2b-discord-0.0.35.drv' failed with exit code 1
error: builder for '/nix/store/ml80q8fx0sj98nya816p329q9ywgkjq4-nvidia-settings-545.29.02.drv' failed with exit code 2
error: builder for '/nix/store/ykahq24ibk1h5c8d7ppjvvnfhvzi3fri-opera-100.0.4815.47.drv' failed with exit code 1
```
I suggest you open separate issues for each of these (after checking that no issue was opened yet). Please provide a git revision and an attribute that fails such that I can do
```
git checkout abcdefg && nix-build -A attribute
```
to reproduce.
