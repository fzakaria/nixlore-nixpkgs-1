From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clash-verge-rev: 1.6.6 -> 1.6.4, build from source
Date: Thu, 22 Aug 2024 13:08:42 +0000
Message-ID: <318525.c2304631808@nixpkgs.nixlore.dev>
In-Reply-To: <318525@nixpkgs.nixlore.dev>
References: <318525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318525#issuecomment-2304631808
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we should use something like

```
    substituteInPlace src/core/core.rs \
      --replace-fail 'new_sidecar(clash_core)?' 'new(clash_core)'
```

to make clash verge find core from path so that we don't need to hardcode the core. If the user want to use a different core they don't need to rebuild the whole clash-verge.
