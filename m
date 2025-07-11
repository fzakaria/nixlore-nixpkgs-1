From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netdata: fix claiming of instance
Date: Fri, 11 Jul 2025 22:59:26 +0000
Message-ID: <424409.r3012225352@nixpkgs.nixlore.dev>
In-Reply-To: <424409@nixpkgs.nixlore.dev>
References: <424409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424409#pullrequestreview-3012225352
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me

```console
> journalctl -u netdata.service | grep -i claim
...
Jul 12 00:53:07 XXLPitu-Server netdata-start[183866]: Loaded NETDATA_CLAIM_TOKEN into env
                                                        "claim_id":"XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX",
Jul 12 00:53:08 XXLPitu-Server netdata[183866]: NETDATA STARTUP: in       0 ms, saved bearer tokens - next: claiming info
Jul 12 00:53:08 XXLPitu-Server netdata[183866]: CLAIM: Found a valid claimed_id, setting state to AGENT_CLAIMED
...
```

Reviewed-by: rhoriguchi <rhoriguchi@users.noreply.github.com>
