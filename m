From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tusd: embed version in binary
Date: Tue, 20 May 2025 13:05:55 +0000
Message-ID: <409019.c2894338298@nixpkgs.nixlore.dev>
In-Reply-To: <409019@nixpkgs.nixlore.dev>
References: <409019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409019#issuecomment-2894338298
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS VM tests I wrote have a race condition:

```
client # curl: (7) Failed to connect to server port 1080 after 8 ms: Could not connect to server
client # [    5.621267] network-addresses-eth1-start[795]: adding address 192.168.1.1/24... done
```

Fix:

```python
client.wait_for_unit("network.target")
```

I'll push a commit in front of the one in this PR to fix that.
