From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thanos: Changed query.replica-labels to a list parameter
Date: Mon, 11 Dec 2023 00:07:31 +0000
Message-ID: <273443.r1774132968@nixpkgs.nixlore.dev>
In-Reply-To: <273443@nixpkgs.nixlore.dev>
References: <273443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273443#pullrequestreview-1774132968
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested NixOS module with `query.replica-labels = ["replica" "rack"];`, the generated SystemD file contains the `query.replica-label` CLI argument as expected:

```console
ExecStart=/nix/store/iz2pvk2cd88k60sn8xpsqdxb0gm6gka9-thanos-0.32.5/bin/thanos query \
  --endpoint="prometheus:19090" \
  --http-address="0.0.0.0:9090" \
  --query.replica-label="replica" \
  --query.replica-label="rack"
```

:heavy_check_mark: 

Thank you for this fix! :+1: 

EDIT: I added a backport: release-23.11 label to your PR to also fix this issue in NixOS 23.11

Reviewed-by: anthonyroussel <anthonyroussel@users.noreply.github.com>
