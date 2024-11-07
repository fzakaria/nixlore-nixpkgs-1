From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple-sdk: only rewrite old SDK paths
Date: Thu, 07 Nov 2024 15:10:39 +0000
Message-ID: <353383.c2462481659@nixpkgs.nixlore.dev>
In-Reply-To: <353383@nixpkgs.nixlore.dev>
References: <353383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353383#issuecomment-2462481659
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your reply @reckenrode (here and elsewhere), it's helping me learn how the system works!
I based my assumption off of:
```
$ git branch --remote --contains e166c9bb94431551b3ac4c0674261144171e5775
  origin/emily/push-nkyqpvqvxwzn
  origin/llvm-19
  origin/staging
  origin/staging-next
```
And the fact that https://github.com/NixOS/nixpkgs/pull/354201 was created a few days after this change was merged into `staging`?

I have a hard time navigating Hydra, but I think the [latest evaluation](https://hydra.nixos.org/eval/1809836#tabs-inputs) of `nixpkgs:staging-next` is being built off of https://github.com/NixOS/nixpkgs.git revision 127a31c3cf6e9ed385392357d72a65bbd5afe8b0
which contained this change:
```
$ git merge-base --is-ancestor e166c9bb94431551b3ac4c0674261144171e5775 127a31c3cf6e9ed385392357d72a65bbd5afe8b0 ; echo $?
0
```
And I *think* that's the evaluation that's reporting that `zig.x86_64-darwin` [has been removed](https://hydra.nixos.org/job/nixpkgs/staging-next/zig.x86_64-darwin) from?
