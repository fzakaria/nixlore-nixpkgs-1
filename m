From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [23.11] Revert "[Backport staging-23.11] dnsmasq: 2.89 -> 2.90"
Date: Sun, 18 Feb 2024 17:52:09 +0000
Message-ID: <289790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289790
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#288796

Noticed that this breaks `nixosTests.prometheus-exporters.dnsmasq`:

```
dnsmasq: must succeed: curl -sSf http://localhost:9153/metrics | grep 'dnsmasq_leases 0'
dnsmasq # curl: (22) The requested URL returned error: 500
```

Perhaps we should revert given the CVEs are only DoS via cpu consumption?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/289790
base-commit: 9495f91459fbad786b82393ede38b7a1f8e8f463
