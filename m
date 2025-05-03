From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noseyparker: use vectorscan instead of hyperscan
Date: Sat, 03 May 2025 14:43:35 +0000
Message-ID: <393525.c2848656810@nixpkgs.nixlore.dev>
In-Reply-To: <393525@nixpkgs.nixlore.dev>
References: <393525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393525#issuecomment-2848656810
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran a scan on a repository both without and with this commit applied, it returned the same findings:

```
❯ result/bin/noseyparker-cli scan /tmp/VictoriaMetrics
Scanning content [00:00:08]                                                                         Scanned 3.16 GiB from 79,824 blobs in 8 seconds (384.12 MiB/s); 4,763/4,763 new matches

 Rule                                 Findings   Matches 
─────────────────────────────────────────────────────────
 AWS API Credentials                         1        10 
 Azure Connection String                     3         6 
 Generic API Key                            11        45 
 Generic Password                           16       347 
 Generic Secret                              5        32 
 Generic Username and Password               2         6 
 Google OAuth Client Secret                  1         1 
 HTTP Basic Authentication                   1     3,418 
 HTTP Bearer Token                           4       514 
 JSON Web Token (base64url-encoded)          2       375 
 PEM-Encoded Private Key                     9         9 

Run the `report` command next to show finding details.
❯ git revert HEAD
[detached HEAD 7bec0cd19dce] Revert "noseyparker: use vectorscan instead of hyperscan"
❯ nix-build -A noseyparker
this path will be fetched (34.91 MiB download, 34.91 MiB unpacked):
  /nix/store/iscd9c4dg9gmpflkb1qc2m4n1lvklz19-noseyparker-0.23.0
copying path '/nix/store/iscd9c4dg9gmpflkb1qc2m4n1lvklz19-noseyparker-0.23.0' from 'https://nixos.tvix.store'...
/nix/store/iscd9c4dg9gmpflkb1qc2m4n1lvklz19-noseyparker-0.23.0
❯ rm -R datastore.np
❯ result/bin/noseyparker-cli scan /tmp/VictoriaMetrics
Scanning content [00:00:08]                                                                         Scanned 3.16 GiB from 79,824 blobs in 9 seconds (371.76 MiB/s); 4,763/4,763 new matches

 Rule                                 Findings   Matches 
─────────────────────────────────────────────────────────
 AWS API Credentials                         1        10 
 Azure Connection String                     3         6 
 Generic API Key                            11        45 
 Generic Password                           16       347 
 Generic Secret                              5        32 
 Generic Username and Password               2         6 
 Google OAuth Client Secret                  1         1 
 HTTP Basic Authentication                   1     3,418 
 HTTP Bearer Token                           4       514 
 JSON Web Token (base64url-encoded)          2       375 
 PEM-Encoded Private Key                     9         9 

Run the `report` command next to show finding details.
```

Considering this does seem to do the right thing and is also meant to just be a drop-in replacement I'd feel comfortable to merge it. WDYT?
