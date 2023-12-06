From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: nixos/kubernetes: fix k8s easyCerts with certmgr >= 2.0.1
Date: Wed, 06 Dec 2023 12:56:50 +0000
Message-ID: <272450.c1842828970@nixpkgs.nixlore.dev>
In-Reply-To: <272450@nixpkgs.nixlore.dev>
References: <272450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272450#issuecomment-1842828970
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for context (because I didn't report a bug and instead asked on Matrix):
Without this, certmgr fails to start with messages like
```none
Dec 06 06:49:41 nixos certmgr-pre-start[1586]: time="2023-12-06T06:49:41Z" level=warning msg="spec /nix/store/ms4brwbf269chbhkr7l9i0rhdlxv34kb-certmgr.d/apiServer.json has 'file' as part of authority field; this is deprecated in favor of a top level 'ca' field."
Dec 06 06:49:41 nixos certmgr-pre-start[1586]: time="2023-12-06T06:49:41Z" level=error msg="Failed: while loading spec /nix/store/ms4brwbf269chbhkr7l9i0rhdlxv34kb-certmgr.d/apiServer.json: pathway /var/lib/kubernetes/secrets/ca.pem is already managed by spec /nix/store/ms4brwbf269chbhkr7l9i0rhdlxv34kb-certmgr.d/addonManager.json"
```
as e.g. reproduced by this vm
```bash
nix shell --print-build-logs git+https://gist.github.com/jcaesar/2ac7af652199c4ade89ab427df5c6ec2#nixosConfigurations.default.config.system.build.vm -c run-nixos-vm
```
