From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lowdown: add flag to disable the Darwin sandbox
Date: Sun, 06 Oct 2024 22:32:48 +0000
Message-ID: <346945.c2395610078@nixpkgs.nixlore.dev>
In-Reply-To: <346945@nixpkgs.nixlore.dev>
References: <346945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346945#issuecomment-2395610078
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-vet` failure is spurious.

that's correct, new entries to `all-packages.nix` that use `callPackage` are not allowed

instead you can do something like 

```
 lowdown-unsandboxed = lowdown.override {
    enableDarwinSandbox = false;
  };
```
