From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/nginx: not "before" ACME certs using DNS validation"
Date: Tue, 18 Feb 2025 02:14:24 +0000
Message-ID: <382401.c2664452346@nixpkgs.nixlore.dev>
In-Reply-To: <382401@nixpkgs.nixlore.dev>
References: <382401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382401#issuecomment-2664452346
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't remember making that PR because it's been in limbo for a while, but I think this is better fixed by https://github.com/NixOS/nixpkgs/pull/355054. It ensures the service that creates the account is a cert that uses DNS validation, if one exists.  
So in the example from above, we break the "`acme-a.example.com` before `acme-account-X.target`" dependency:
```plain
          ┌──────────────────┐
          │acme-b.example.com│    (DNS validation)
          └───┬────────────┬─┘
              │            │
              │            │
┌─────────────▼───────┐  ┌─▼───────────┐
│acme-account-X.target│  │nginx.service│
└─────────────┬───────┘  └─┬───────────┘
              │            │
              │            │
          ┌───▼────────────▼─┐
          │acme-a.example.com│    (HTTP validation)
          └──────────────────┘

```
