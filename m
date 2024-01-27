From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reth: init at 1.3.12
Date: Sat, 27 Jan 2024 07:09:32 +0000
Message-ID: <284172.c1913047090@nixpkgs.nixlore.dev>
In-Reply-To: <284172@nixpkgs.nixlore.dev>
References: <284172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284172#issuecomment-1913047090
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm looks like oborg-eval isn't happy about something, but it's not immediately obvious to me reading the description of looking at the trace:

```
This PR does not cleanly list package outputs after merging.
```
:thinking: 

The trace appears to point to some sort of issue related to `import-cargo-lock.nix` and `source` not being available?

```
       at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-1/pkgs/build-support/rust/import-cargo-lock.nix:45:10:

           44|     if lockFile != null
           45|     then builtins.readFile lockFile
             |          ^
           46|     else args.lockFileContents;

       error: path '/nix/store/pbm5jyz0x5rg8l4pwsmrj8vk80q0hxn4-source.drv' is not valid
```

Seems related: https://github.com/NixOS/ofborg/issues/518
