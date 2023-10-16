From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildEnv`: not referencing all of its inputs
Date: Mon, 16 Oct 2023 17:37:57 +0000
Message-ID: <261454.c1764959735@nixpkgs.nixlore.dev>
In-Reply-To: <261454@nixpkgs.nixlore.dev>
References: <261454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261454#issuecomment-1764959735
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only solution to this problem I see would be to bind all inputs to the output like (or whatever the equivalent is with perl):
```
mkdir $out/.inputs
for input in inputs; do
   ln -s $input $out/.inputs
done
```
I'd be happy to make that behavior was optional and opt-in.

But I'd love ideas here!
