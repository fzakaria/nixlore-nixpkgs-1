From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaction: 2.0.1 -> 2.1.0
Date: Wed, 25 Jun 2025 19:31:49 +0000
Message-ID: <419408.c3005912118@nixpkgs.nixlore.dev>
In-Reply-To: <419408@nixpkgs.nixlore.dev>
References: <419408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419408#issuecomment-3005912118
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I disabled time-based tests.
I checked which tests failed with this command to artificially reduce CPU resources:
```bash
# first compile it with normal resources
cargo test
# then run the tests again with constrained resources
sudo systemd-run \
  --wait \
  -p User=$(id -u) \
  -p CPUQuota=1% \
  -p WorkingDirectory=$(pwd) \
  -p Environment=PATH=/run/current-system/sw/bin/ \
  cargo test
```
