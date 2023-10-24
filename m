From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quarto: 1.3.450 -> 1.4.550
Date: Tue, 24 Oct 2023 11:43:04 +0000
Message-ID: <263108.c1777045433@nixpkgs.nixlore.dev>
In-Reply-To: <263108@nixpkgs.nixlore.dev>
References: <263108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263108#issuecomment-1777045433
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it needs more work: the package builds and installs, but running `quarto check` results in the following error:

```
Quarto 1.4.444

[✓] Checking versions of quarto binary dependencies...
ERROR: Error executing '/nix/store/fhja5l5knmha9wqh7ssc5hm1cqsrwcf1-quarto-1.4.444/bin/tools/x86_64/pandoc': No such file or directory (os error 2)

Stack trace:
    at execProcess (file:///nix/store/fhja5l5knmha9wqh7ssc5hm1cqsrwcf1-quarto-1.4.444/bin/quarto.js:5279:15)
    at checkVersions (file:///nix/store/fhja5l5knmha9wqh7ssc5hm1cqsrwcf1-quarto-1.4.444/bin/quarto.js:97339:38)
    at check (file:///nix/store/fhja5l5knmha9wqh7ssc5hm1cqsrwcf1-quarto-1.4.444/bin/quarto.js:97312:19)
    at Command.fn (file:///nix/store/fhja5l5knmha9wqh7ssc5hm1cqsrwcf1-quarto-1.4.444/bin/quarto.js:97593:11)
    at Command.execute (file:///nix/store/fhja5l5knmha9wqh7ssc5hm1cqsrwcf1-quarto-1.4.444/bin/quarto.js:8111:[24](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6626213235/job/17998683165#step:5:25))
    at Command.parseCommand (file:///nix/store/fhja5l5knmha9wqh7ssc5hm1cqsrwcf1-quarto-1.4.444/bin/quarto.js:8007:[25](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6626213235/job/17998683165#step:5:26))
    at eventLoopTick (ext:core/01_core.js:183:11)
    at async quarto (file:///nix/store/fhja5l5knmha9wqh7ssc5hm1cqsrwcf1-quarto-1.4.444/bin/quarto.js:11[31](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6626213235/job/17998683165#step:5:32)15:5)
    at async file:///nix/store/fhja5l5knmha9wqh7ssc5hm1cqsrwcf1-quarto-1.4.444/bin/quarto.js:1131[33](https://github.com/b-rodrigues/test_nixpkgs/actions/runs/6626213235/job/17998683165#step:5:34):9
```
