From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init grist core at 1.5.1
Date: Tue, 29 Apr 2025 13:49:18 +0000
Message-ID: <376176.c2839003188@nixpkgs.nixlore.dev>
In-Reply-To: <376176@nixpkgs.nixlore.dev>
References: <376176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376176#issuecomment-2839003188
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a look at the issue today and yesterday

I changed the `run.py` script to mount the entire Nix store in the sandbox, which seems to have resolved the `failed to load /usr/bin/python3: no such file or directory` - the reason for this working is still unclear to me

Unfortunately the script now stalls at this call: https://github.com/gristlabs/grist-core/blob/51dc0d7949d483458c9eb8fd7b6d8feefa4aeaf6/sandbox/gvisor/run.py#L271. I'll try to look into this next issue tomorrow

My version of the script is here https://github.com/Scandiravian/grist-core/blob/nix-debug/sandbox/gvisor/run.py. It can be run by changing the source for `grist-core` to:

```nix
src = fetchFromGitHub {
  owner = "Scandiravian";
  repo = "grist-core";
  rev = "8023ac462fdf780055b198b7b2efa7f0797149f6";
  hash = "sha256-JAWPuVI3rf8EcRWND2JdeLjQnAV1mKEDU0HHB+JOFTg=";
};
```

My plan going forward is to fix the stalling issue, then figure out the root cause of both of them to determine whether it's possible to fix the issues in this PR or if it needs to be done upstream
