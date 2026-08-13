From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve the retry attempts, error conditions, and IPv6 attempts for fetching ec2 metadata from IMDS
Date: Thu, 13 Aug 2026 15:37:43 +0000
Message-ID: <314427.c5282584229@nixpkgs.nixlore.dev>
In-Reply-To: <314427@nixpkgs.nixlore.dev>
References: <314427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314427#issuecomment-5282584229
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about doing something like:
```bash
iter_rounds=0
while true; do
nc -z "$imds_ipv4_addr" 80 -w 1 && { IMDS_USE_IPV6=false; break; } || true
nc -z "$imds_ipv6_addr" 80 -w 1 && { IMDS_USE_IPV6=true; break; } || true
iter_rounds+=1
sleep "$((iter_rounds*0.5))
done
```
