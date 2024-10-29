From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mud: init at 1.0.1
Date: Tue, 29 Oct 2024 07:45:54 +0000
Message-ID: <350895.c2443477221@nixpkgs.nixlore.dev>
In-Reply-To: <350895@nixpkgs.nixlore.dev>
References: <350895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350895#issuecomment-2443477221
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to ofborg, the version check fails on the darwin systems

Yes, indeed. It tries to write in `/var/empty`.
Can you try adding
```nix
preCheck = ''
  export HOME=$(mktemp -d)
'';
```
?
