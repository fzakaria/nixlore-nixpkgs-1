From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postfix-tlspol: init
Date: Fri, 20 Jun 2025 22:23:23 +0000
Message-ID: <415482.c2993041330@nixpkgs.nixlore.dev>
In-Reply-To: <415482@nixpkgs.nixlore.dev>
References: <415482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415482#issuecomment-2993041330
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please show the output of

```
ls -al /run/postfix-tlspol/
```

The socket should be 0660 (g+rw) and the runtime dir 1755 (g+rx). The UMask (0117) only allows u+rw,g+rw for files created.
