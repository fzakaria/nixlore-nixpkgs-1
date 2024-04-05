From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuget-to-nix: Add support for nuget.config
Date: Fri, 05 Apr 2024 16:57:18 +0000
Message-ID: <296134.c2040263219@nixpkgs.nixlore.dev>
In-Reply-To: <296134@nixpkgs.nixlore.dev>
References: <296134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296134#issuecomment-2040263219
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated example with two cases 
```console 
nix run github:anpin/nuget-to-nix-with-private-feed#with-config $GH_USERNAME $GH_PAT
```
and 
```console 
nix run github:anpin/nuget-to-nix-with-private-feed#no-config $GH_USERNAME $GH_PAT
```
the latter will fail in middle 
```
{ fetchNuGet }: [
  (fetchNuGet { pname = "Akka"; version = "1.5.15"; sha256 = "1zkal4d8pmyhh3j63fqbkcbnmwwfd0qbzdqmg6rgfqpw4xji2rlz"; })
  (fetchNuGet { pname = "Akka.Analyzers"; version = "0.2.1"; sha256 = "1hbdmgbn6yvyidg26y2a053ga56rjq0dgvv5vdh9yhbh8fviynvw"; })
  (fetchNuGet { pname = "Akka.DependencyInjection"; version = "1.5.15"; sha256 = "19a1szh49h77ik8mbzfjn3jj7kcgzswj5m77x59151yrw0aiwv0h"; })
  (fetchNuGet { pname = "Akka.Hosting"; version = "1.5.15"; sha256 = "1aj0r4xd1wrcn2hzqxsj3lzlrn58ll9yc6ndaiqczbkm1ncx38xr"; })
  (fetchNuGet { pname = "Akka.Persistence"; version = "1.5.15"; sha256 = "0q20rl063f0sbjsvmp1qn1shx9w8ydmid2d3si8nn57lbrkh78ch"; })
  (fetchNuGet { pname = "Akka.Persistence.Hosting"; version = "1.5.15"; sha256 = "1b2pbp6ipkq6h5kkjllrqsn93pskajg37iblxb18p1xc8w0bpj10"; })
Couldn't find akka.persistence.postgresql 1.5.15.2-json at https://api.nuget.org/v3/index.json, have you forgotten to provide nuget.config path?
```
 you can use my credentials as I don't have any private packages on gh anyway  (short-lived token with only read:packages permission)
```console
export GH_PAT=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
export GH_USERNAME=anpin
```
