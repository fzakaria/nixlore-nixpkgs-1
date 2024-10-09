From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.tensorflow: use tensorflow-bin by default
Date: Wed, 09 Oct 2024 20:21:36 +0000
Message-ID: <345658.c2403359979@nixpkgs.nixlore.dev>
In-Reply-To: <345658@nixpkgs.nixlore.dev>
References: <345658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345658#issuecomment-2403359979
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, I don't really see what you mean. You don't suggest to override all necessary callPackages calls manually ? Is there a way to do so globally ?

No, sorry for being obscure.
I meant that this is another instance of our `callPackage`/`makeScope` mechanism being too weak: just as we lack decent tools for choosing splices or dealing with symbol collision, here we need a tool to instruct callPackage to consume tensorflow-bin when providing the tensorflow arguments. I really think that `(import <nixpgks> { }).python3Packages.tensorflow` should not change (i.e. should point at the source build), and that interfaces of downstream packages should not change (i.e. their `.override` lambdas should expect the name "tensorflow", not "tensorflow-bin"), but we should (NOTE: this is where we lack tools) instruct the IoC-container should be inject tensorflow-bin whenever one asks for tensorflow.

Of course I acknowledge I couldn't block this change as an emergency measure based only on nonsensical purist considerations... maybe in future in situations like this we agree on a  deadline for merging?

@zeuner I'm sooo happy to hear this:)
